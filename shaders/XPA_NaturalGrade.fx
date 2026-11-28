#include "ReShade.fxh"

uniform float XPA_Saturation <
    ui_label = "Saturation";
    ui_min = 0.85; ui_max = 1.20; ui_step = 0.01;
> = 1.04;

uniform float XPA_Contrast <
    ui_label = "Contrast";
    ui_min = 0.90; ui_max = 1.12; ui_step = 0.01;
> = 1.025;

uniform float XPA_WarmHighlights <
    ui_label = "Warm highlights";
    ui_min = 0.0; ui_max = 0.04; ui_step = 0.001;
> = 0.008;

texture2D XPA_BackBuffer : COLOR;
sampler2D XPA_BackBufferSampler
{
    Texture = XPA_BackBuffer;
};

float4 XPA_NaturalGradePS(float4 position : SV_Position, float2 texcoord : TEXCOORD0) : SV_Target
{
    float3 color = tex2D(XPA_BackBufferSampler, texcoord).rgb;
    float luminance = dot(color, float3(0.2126, 0.7152, 0.0722));

    color = lerp(luminance.xxx, color, XPA_Saturation);
    color = (color - 0.5) * XPA_Contrast + 0.5;

    float highlight = smoothstep(0.55, 1.0, luminance);
    color += XPA_WarmHighlights * highlight * float3(1.0, 0.35, -0.18);

    return float4(saturate(color), 1.0);
}

technique XPA_NaturalGrade
{
    pass
    {
        VertexShader = PostProcessVS;
        PixelShader = XPA_NaturalGradePS;
    }
}
