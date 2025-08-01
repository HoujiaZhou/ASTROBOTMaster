Shader "Custom/HealthBarShader"
{
    Properties
    {
        _Red ("Red", Color) = (1, 0, 0, 1) // 血量条颜色
        _Blue("Blue",Color) = (0, 0, 1, 1)
        _BackgroundColor ("Background Color", Color) = (0.2, 0.2, 0.2, 1) // 背景颜色
        _FillAmount ("Fill Amount", Range(0, 1)) = 1.0 // 血量百分比（0~1）
    }
    SubShader
    {
        Tags
        {
            "RenderType"="Opaque"
        }

        Pass
        {
            // 基本的顶点着色器
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"

            // Properties
            uniform float _FillAmount;
            uniform float4 _Red;
            uniform float4 _Blue;
            uniform float4 _BackgroundColor;

            struct appdata
            {
                float4 vertex : POSITION;
                float2 uv : TEXCOORD0;
            };

            struct v2f
            {
                float4 pos : SV_POSITION;
                float4 color : COLOR;
            };

            v2f vert(appdata v)
            {
                v2f o;
                o.pos = UnityObjectToClipPos(v.vertex);
                o.color = _BackgroundColor;
                return o;
            }

            half4 frag(v2f i) : SV_Target
            {
                // 根据UV的X轴值决定是否显示血量
                if (i.pos.x > _FillAmount)
                    discard; // 不显示多余的部分
                return _Red;
            }
            ENDCG
        }
    }

    Fallback "Diffuse"
}