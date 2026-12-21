// ボス撃破時の粒子化演出に使用するGPUパーティクル用シェーダー。
#include "HuskParticles.hlsli"

StructuredBuffer<particle> particle_buffer : register(t9);

float random01(uint seed)
{
    return frac(sin((float)seed * 12.9898f) * 43758.5453f);
}

float getParticleLifetime(uint id)
{
    const float lifetimeRandom = random01(id * 3u + 31u);
    return lifetime * lerp(lifetime_min_multiplier, lifetime_max_multiplier, lifetimeRandom);
}

[maxvertexcount(4)]
void main(point VS_OUT input[1] : SV_POSITION, inout TriangleStream<GS_OUT> output)
{
    const float3 billboard[] =
    {
        float3(-1.0f, -1.0f, 0.0f), // Bottom-left corner
		float3(-1.0f, +1.0f, 0.0f), // Top-left corner
		float3(+1.0f, -1.0f, 0.0f), // Bottom-right corner
		float3(+1.0f, +1.0f, 0.0f), // Top-right corner
    };
    const float2 texcoords[] =
    {
        float2(0.0f, 1.0f), // Bottom-left 
		float2(0.0f, 0.0f), // Top-left
		float2(1.0f, 1.0f), // Bottom-right
		float2(1.0f, 0.0f), // Top-right
    };
	
    particle p = particle_buffer[input[0].vertex_id];
    if (p.state == 2)
    {
        return;
    }

    // Keep the displayed subset stable across frames while reducing silhouette density.
    const float displayRandom = random01(input[0].vertex_id * 3u + 47u);
    if (displayRandom >= saturate(display_ratio))
    {
        return;
    }

    // Highlight the attached surface only; detached particles use their own age glow.
    // normalizedX is the captured scalar, never recomputed from a moving position.
    const float boundaryDistance = abs(p.normalizedX - death_progress);
    const float boundaryMask = p.state == 0 && boundary_width > 0.0f
        ? 1.0f - smoothstep(0.0f, max(boundary_width, 0.0001f), boundaryDistance)
        : 0.0f;
    // Duration includes the hold and fade: default 0-.15s hold, .15-.25s fade.
    const float glowDuration = max(detach_glow_duration, 0.0001f);
    const float detachMask = p.state == 1 && detach_glow_duration > 0.0f
        ? 1.0f - smoothstep(glowDuration * 0.6f, glowDuration, p.age)
        : 0.0f;
    const float3 boundaryColor = float3(0.65f, 0.85f, 1.0f);
    const float3 detachColor = float3(0.12f, 0.45f, 1.0f);
    const float3 glow = boundaryColor * boundaryMask * max(boundary_emissive_strength, 0.0f)
        + detachColor * detachMask * max(detach_glow_strength, 0.0f);

    // Render-only correction of the attached body. Keep captured color and glow intact.
    float3 bodyColor = p.color.rgb;
    if (p.state == 0)
    {
        bodyColor *= max(body_color_multiplier, float3(0.0f, 0.0f, 0.0f))
            * max(body_brightness, 0.0f);
    }

    float3 Z = normalize(p.normal);
    float3 X = normalize(cross(Z, float3(0, 1, 0)));
    float3 Y = normalize(cross(Z, X));
    row_major float3x3 R = { X, Y, Z };

	[unroll]
    for (uint vertex_index = 0; vertex_index < 4; ++vertex_index)
    {
        GS_OUT element;
        float3 corner_pos = billboard[vertex_index] * particle_size;

        element.position = mul(float4(p.position + mul(corner_pos, R), 1), viewProjection);
        const float particleLifetime = max(getParticleLifetime(input[0].vertex_id), 0.0001f);
        const float lifeRatio = saturate(p.age / particleLifetime);
        const float fadeStart = saturate(fade_start_ratio);
        const float fadeDenominator = max(1.0f - fadeStart, 0.0001f);
        const float fade = p.state == 1
            ? (lifeRatio >= fadeStart
                ? 1.0f - saturate((lifeRatio - fadeStart) / fadeDenominator)
                : 1.0f)
            : 1.0f;
        // Read the captured scalar, never the moving position. Preserve p.color.
        const float normalizedX = saturate(p.normalizedX);
        const float3 debugColor = normalizedX <= 0.5f
            ? lerp(float3(1, 0, 0), float3(0, 1, 0), normalizedX * 2.0f)
            : lerp(float3(0, 1, 0), float3(0, 0, 1), (normalizedX - 0.5f) * 2.0f);
        element.color = float4(
            debug_normalized_x > 0.5f ? debugColor : bodyColor + glow, p.color.a * fade);
        element.texcoord = texcoords[vertex_index];
        output.Append(element);
    }

    output.RestartStrip();
}
