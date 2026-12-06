Shader "Projector/Tattoo"
{
	Properties
	{
		_ShadowTex ("Cookie", 2D) = "white" {}
	}
	SubShader
	{
		Tags { "QUEUE" = "Transparent+100" "RenderType" = "Transparent" }
		Pass
		{
			Tags { "QUEUE" = "Transparent+100" "RenderType" = "Transparent" }
			Blend OneMinusSrcAlpha SrcAlpha
			ColorMask RGB
			ZWrite Off
			Fog
			{
				Mode Off
				Color [unity_FogColor]
				Density [unity_FogDensity]
				Range [unity_FogStart], [unity_FogEnd]
			}
			GpuProgramID 25870

			HLSLPROGRAM

			// https://docs.unity3d.com/Manual/SL-PragmaDirectives.html
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0


			float4x4 unity_Projector;
			float4x4 unity_ObjectToWorld;
			float4x4 unity_MatrixVP;

			static float4 vertex_uniform_buffer_0[6];
			static float4 vertex_uniform_buffer_1[4];
			static float4 vertex_uniform_buffer_2[21];
			static float4 gl_Position;
			static float4 vertex_input_0;
			static float4 vertex_input_1;
			static float3 vertex_input_2;
			static float4 vertex_input_3;
			static float4 vertex_output_1;

			struct Vertex_Stage_Input
			{
				float4 vertex_input_0 : POSITION; // POSITION
				float4 vertex_input_1 : TANGENT; // TANGENT
				float3 vertex_input_2 : NORMAL; // NORMAL
				float4 vertex_input_3 : TEXCOORD; // TEXCOORD
			};

			struct Vertex_Stage_Output
			{
				float4 vertex_output_1 : TEXCOORD; // TEXCOORD
				float4 gl_Position : SV_Position;
			};

			void vert_main()
			{
				precise float vertex_unnamed_45 = vertex_input_0.y * vertex_uniform_buffer_1[1u].x;
				precise float vertex_unnamed_46 = vertex_input_0.y * vertex_uniform_buffer_1[1u].y;
				precise float vertex_unnamed_47 = vertex_input_0.y * vertex_uniform_buffer_1[1u].z;
				precise float vertex_unnamed_48 = vertex_input_0.y * vertex_uniform_buffer_1[1u].w;
				precise float vertex_unnamed_82 = mad(vertex_uniform_buffer_1[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].x, vertex_input_0.x, vertex_unnamed_45)) + vertex_uniform_buffer_1[3u].x;
				precise float vertex_unnamed_83 = mad(vertex_uniform_buffer_1[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].y, vertex_input_0.x, vertex_unnamed_46)) + vertex_uniform_buffer_1[3u].y;
				precise float vertex_unnamed_84 = mad(vertex_uniform_buffer_1[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].z, vertex_input_0.x, vertex_unnamed_47)) + vertex_uniform_buffer_1[3u].z;
				precise float vertex_unnamed_85 = mad(vertex_uniform_buffer_1[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].w, vertex_input_0.x, vertex_unnamed_48)) + vertex_uniform_buffer_1[3u].w;
				precise float vertex_unnamed_93 = vertex_unnamed_83 * vertex_uniform_buffer_2[18u].x;
				precise float vertex_unnamed_94 = vertex_unnamed_83 * vertex_uniform_buffer_2[18u].y;
				precise float vertex_unnamed_95 = vertex_unnamed_83 * vertex_uniform_buffer_2[18u].z;
				precise float vertex_unnamed_96 = vertex_unnamed_83 * vertex_uniform_buffer_2[18u].w;
				gl_Position.x = mad(vertex_uniform_buffer_2[20u].x, vertex_unnamed_85, mad(vertex_uniform_buffer_2[19u].x, vertex_unnamed_84, mad(vertex_uniform_buffer_2[17u].x, vertex_unnamed_82, vertex_unnamed_93)));
				gl_Position.y = mad(vertex_uniform_buffer_2[20u].y, vertex_unnamed_85, mad(vertex_uniform_buffer_2[19u].y, vertex_unnamed_84, mad(vertex_uniform_buffer_2[17u].y, vertex_unnamed_82, vertex_unnamed_94)));
				gl_Position.z = mad(vertex_uniform_buffer_2[20u].z, vertex_unnamed_85, mad(vertex_uniform_buffer_2[19u].z, vertex_unnamed_84, mad(vertex_uniform_buffer_2[17u].z, vertex_unnamed_82, vertex_unnamed_95)));
				gl_Position.w = mad(vertex_uniform_buffer_2[20u].w, vertex_unnamed_85, mad(vertex_uniform_buffer_2[19u].w, vertex_unnamed_84, mad(vertex_uniform_buffer_2[17u].w, vertex_unnamed_82, vertex_unnamed_96)));
				precise float vertex_unnamed_143 = vertex_input_0.y * vertex_uniform_buffer_0[3u].x;
				precise float vertex_unnamed_144 = vertex_input_0.y * vertex_uniform_buffer_0[3u].y;
				precise float vertex_unnamed_145 = vertex_input_0.y * vertex_uniform_buffer_0[3u].z;
				precise float vertex_unnamed_146 = vertex_input_0.y * vertex_uniform_buffer_0[3u].w;
				vertex_output_1.x = mad(vertex_uniform_buffer_0[5u].x, vertex_input_0.w, mad(vertex_uniform_buffer_0[4u].x, vertex_input_0.z, mad(vertex_uniform_buffer_0[2u].x, vertex_input_0.x, vertex_unnamed_143)));
				vertex_output_1.y = mad(vertex_uniform_buffer_0[5u].y, vertex_input_0.w, mad(vertex_uniform_buffer_0[4u].y, vertex_input_0.z, mad(vertex_uniform_buffer_0[2u].y, vertex_input_0.x, vertex_unnamed_144)));
				vertex_output_1.z = mad(vertex_uniform_buffer_0[5u].z, vertex_input_0.w, mad(vertex_uniform_buffer_0[4u].z, vertex_input_0.z, mad(vertex_uniform_buffer_0[2u].z, vertex_input_0.x, vertex_unnamed_145)));
				vertex_output_1.w = mad(vertex_uniform_buffer_0[5u].w, vertex_input_0.w, mad(vertex_uniform_buffer_0[4u].w, vertex_input_0.z, mad(vertex_uniform_buffer_0[2u].w, vertex_input_0.x, vertex_unnamed_146)));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(unity_Projector[0][0], unity_Projector[1][0], unity_Projector[2][0], unity_Projector[3][0]);
				vertex_uniform_buffer_0[3] = float4(unity_Projector[0][1], unity_Projector[1][1], unity_Projector[2][1], unity_Projector[3][1]);
				vertex_uniform_buffer_0[4] = float4(unity_Projector[0][2], unity_Projector[1][2], unity_Projector[2][2], unity_Projector[3][2]);
				vertex_uniform_buffer_0[5] = float4(unity_Projector[0][3], unity_Projector[1][3], unity_Projector[2][3], unity_Projector[3][3]);

				vertex_uniform_buffer_1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
				vertex_uniform_buffer_1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
				vertex_uniform_buffer_1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
				vertex_uniform_buffer_1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

				vertex_uniform_buffer_2[17] = float4(unity_MatrixVP[0][0], unity_MatrixVP[1][0], unity_MatrixVP[2][0], unity_MatrixVP[3][0]);
				vertex_uniform_buffer_2[18] = float4(unity_MatrixVP[0][1], unity_MatrixVP[1][1], unity_MatrixVP[2][1], unity_MatrixVP[3][1]);
				vertex_uniform_buffer_2[19] = float4(unity_MatrixVP[0][2], unity_MatrixVP[1][2], unity_MatrixVP[2][2], unity_MatrixVP[3][2]);
				vertex_uniform_buffer_2[20] = float4(unity_MatrixVP[0][3], unity_MatrixVP[1][3], unity_MatrixVP[2][3], unity_MatrixVP[3][3]);

				vertex_input_0 = stage_input.vertex_input_0;
				vertex_input_1 = stage_input.vertex_input_1;
				vertex_input_2 = stage_input.vertex_input_2;
				vertex_input_3 = stage_input.vertex_input_3;
				vert_main();
				Vertex_Stage_Output stage_output;
				stage_output.gl_Position = gl_Position;
				stage_output.vertex_output_1 = vertex_output_1;
				return stage_output;
			}


			Texture2D<float4> _ShadowTex;
			SamplerState sampler_ShadowTex;

			static float4 fragment_input_1;
			static float4 fragment_output_0;

			struct Fragment_Stage_Input
			{
				float4 fragment_input_1 : TEXCOORD; // TEXCOORD
			};

			struct Fragment_Stage_Output
			{
				float4 fragment_output_0 : SV_Target0;
			};

			void frag_main()
			{
				precise float fragment_unnamed_31 = fragment_input_1.x / fragment_input_1.w;
				precise float fragment_unnamed_32 = fragment_input_1.y / fragment_input_1.w;
				float4 fragment_unnamed_36 = _ShadowTex.Sample(sampler_ShadowTex, float2(fragment_unnamed_31, fragment_unnamed_32));
				bool fragment_unnamed_53 = fragment_input_1.w < 0.0f;
				fragment_output_0.x = fragment_unnamed_53 ? 0.0f : mad(fragment_unnamed_36.x, 1.0f, 0.0f);
				fragment_output_0.y = fragment_unnamed_53 ? 0.0f : mad(fragment_unnamed_36.y, 1.0f, 0.0f);
				fragment_output_0.z = fragment_unnamed_53 ? 0.0f : mad(fragment_unnamed_36.z, 1.0f, 0.0f);
				fragment_output_0.w = fragment_unnamed_53 ? 1.0f : mad(fragment_unnamed_36.w, -1.0f, 1.0f);
			}

			Fragment_Stage_Output frag(Fragment_Stage_Input stage_input)
			{
				fragment_input_1 = stage_input.fragment_input_1;
				frag_main();
				Fragment_Stage_Output stage_output;
				stage_output.fragment_output_0 = fragment_output_0;
				return stage_output;
			}


			ENDHLSL
		}
	}
}
