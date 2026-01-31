#version 430
//#include <required.glsl> // [HACK 4/6/2023] See SCC shader_merger.cpp
// SCC_BACKEND_SHADER_FLAGS_BEGIN__
// SCC_BACKEND_SHADER_FLAG_DISABLE_FRUSTUM_CULLING
// SCC_BACKEND_SHADER_FLAGS_END__
//SG_REFLECTION_BEGIN(200)
//attribute vec4 boneData 5
//attribute vec3 blendShape0Pos 6
//attribute vec3 blendShape0Normal 12
//attribute vec3 blendShape1Pos 7
//attribute vec3 blendShape1Normal 13
//attribute vec3 blendShape2Pos 8
//attribute vec3 blendShape2Normal 14
//attribute vec3 blendShape3Pos 9
//attribute vec3 blendShape4Pos 10
//attribute vec3 blendShape5Pos 11
//attribute vec4 position 0
//attribute vec3 normal 1
//attribute vec4 tangent 2
//attribute vec2 texture0 3
//attribute vec2 texture1 4
//attribute vec4 color 18
//attribute vec3 positionNext 15
//attribute vec3 positionPrevious 16
//attribute vec4 strandProperties 17
//output vec4 sc_FragData0 0
//sampler sampler audioTexSmpSC 0:17
//sampler sampler gradientTexSmpSC 0:18
//sampler sampler intensityTextureSmpSC 0:19
//sampler sampler sc_OITCommonSampler 0:22
//sampler sampler sc_ScreenTextureSmpSC 0:24
//texture texture2D audioTex 0:0:0:17
//texture texture2D gradientTex 0:1:0:18
//texture texture2D intensityTexture 0:2:0:19
//texture texture2D sc_OITAlpha0 0:5:0:22
//texture texture2D sc_OITAlpha1 0:6:0:22
//texture texture2D sc_OITDepthHigh0 0:7:0:22
//texture texture2D sc_OITDepthHigh1 0:8:0:22
//texture texture2D sc_OITDepthLow0 0:9:0:22
//texture texture2D sc_OITDepthLow1 0:10:0:22
//texture texture2D sc_OITFilteredDepthBoundsTexture 0:11:0:22
//texture texture2D sc_OITFrontDepthTexture 0:12:0:22
//texture texture2D sc_ScreenTexture 0:14:0:24
//texture texture2DArray audioTexArrSC 0:27:0:17
//texture texture2DArray gradientTexArrSC 0:28:0:18
//texture texture2DArray intensityTextureArrSC 0:29:0:19
//texture texture2DArray sc_ScreenTextureArrSC 0:32:0:24
//spec_const bool BLEND_MODE_AVERAGE 0 0
//spec_const bool BLEND_MODE_BRIGHT 1 0
//spec_const bool BLEND_MODE_COLOR 2 0
//spec_const bool BLEND_MODE_COLOR_BURN 3 0
//spec_const bool BLEND_MODE_COLOR_DODGE 4 0
//spec_const bool BLEND_MODE_DARKEN 5 0
//spec_const bool BLEND_MODE_DIFFERENCE 6 0
//spec_const bool BLEND_MODE_DIVIDE 7 0
//spec_const bool BLEND_MODE_DIVISION 8 0
//spec_const bool BLEND_MODE_EXCLUSION 9 0
//spec_const bool BLEND_MODE_FORGRAY 10 0
//spec_const bool BLEND_MODE_HARD_GLOW 11 0
//spec_const bool BLEND_MODE_HARD_LIGHT 12 0
//spec_const bool BLEND_MODE_HARD_MIX 13 0
//spec_const bool BLEND_MODE_HARD_PHOENIX 14 0
//spec_const bool BLEND_MODE_HARD_REFLECT 15 0
//spec_const bool BLEND_MODE_HUE 16 0
//spec_const bool BLEND_MODE_INTENSE 17 0
//spec_const bool BLEND_MODE_LIGHTEN 18 0
//spec_const bool BLEND_MODE_LINEAR_LIGHT 19 0
//spec_const bool BLEND_MODE_LUMINOSITY 20 0
//spec_const bool BLEND_MODE_NEGATION 21 0
//spec_const bool BLEND_MODE_NOTBRIGHT 22 0
//spec_const bool BLEND_MODE_OVERLAY 23 0
//spec_const bool BLEND_MODE_PIN_LIGHT 24 0
//spec_const bool BLEND_MODE_REALISTIC 25 0
//spec_const bool BLEND_MODE_SATURATION 26 0
//spec_const bool BLEND_MODE_SOFT_LIGHT 27 0
//spec_const bool BLEND_MODE_SUBTRACT 28 0
//spec_const bool BLEND_MODE_VIVID_LIGHT 29 0
//spec_const bool ENABLE_STIPPLE_PATTERN_TEST 30 0
//spec_const bool SC_USE_CLAMP_TO_BORDER_audioTex 31 0
//spec_const bool SC_USE_CLAMP_TO_BORDER_gradientTex 32 0
//spec_const bool SC_USE_CLAMP_TO_BORDER_intensityTexture 33 0
//spec_const bool SC_USE_UV_MIN_MAX_audioTex 34 0
//spec_const bool SC_USE_UV_MIN_MAX_gradientTex 35 0
//spec_const bool SC_USE_UV_MIN_MAX_intensityTexture 36 0
//spec_const bool SC_USE_UV_TRANSFORM_audioTex 37 0
//spec_const bool SC_USE_UV_TRANSFORM_gradientTex 38 0
//spec_const bool SC_USE_UV_TRANSFORM_intensityTexture 39 0
//spec_const bool UseViewSpaceDepthVariant 40 1
//spec_const bool audioTexHasSwappedViews 41 0
//spec_const bool gradientTexHasSwappedViews 42 0
//spec_const bool intensityTextureHasSwappedViews 43 0
//spec_const bool sc_BlendMode_Add 44 0
//spec_const bool sc_BlendMode_AddWithAlphaFactor 45 0
//spec_const bool sc_BlendMode_AlphaTest 46 0
//spec_const bool sc_BlendMode_AlphaToCoverage 47 0
//spec_const bool sc_BlendMode_ColoredGlass 48 0
//spec_const bool sc_BlendMode_Custom 49 0
//spec_const bool sc_BlendMode_Max 50 0
//spec_const bool sc_BlendMode_Min 51 0
//spec_const bool sc_BlendMode_Multiply 52 0
//spec_const bool sc_BlendMode_MultiplyOriginal 53 0
//spec_const bool sc_BlendMode_Normal 54 0
//spec_const bool sc_BlendMode_PremultipliedAlpha 55 0
//spec_const bool sc_BlendMode_PremultipliedAlphaAuto 56 0
//spec_const bool sc_BlendMode_PremultipliedAlphaHardware 57 0
//spec_const bool sc_BlendMode_Screen 58 0
//spec_const bool sc_DepthOnly 59 0
//spec_const bool sc_FramebufferFetch 60 0
//spec_const bool sc_MotionVectorsPass 61 0
//spec_const bool sc_OITCompositingPass 62 0
//spec_const bool sc_OITDepthBoundsPass 63 0
//spec_const bool sc_OITDepthGatherPass 64 0
//spec_const bool sc_OITDepthPrepass 65 0
//spec_const bool sc_OITFrontLayerPass 66 0
//spec_const bool sc_OITMaxLayers4Plus1 67 0
//spec_const bool sc_OITMaxLayers8 68 0
//spec_const bool sc_OITMaxLayersVisualizeLayerCount 69 0
//spec_const bool sc_OutputBounds 70 0
//spec_const bool sc_ProjectiveShadowsCaster 71 0
//spec_const bool sc_ProjectiveShadowsReceiver 72 0
//spec_const bool sc_RenderAlphaToColor 73 0
//spec_const bool sc_ScreenTextureHasSwappedViews 74 0
//spec_const bool sc_TAAEnabled 75 0
//spec_const bool sc_VertexBlending 76 0
//spec_const bool sc_VertexBlendingUseNormals 77 0
//spec_const bool sc_Voxelization 78 0
//spec_const int NODE_27_DROPLIST_ITEM 79 0
//spec_const int SC_SOFTWARE_WRAP_MODE_U_audioTex 80 -1
//spec_const int SC_SOFTWARE_WRAP_MODE_U_gradientTex 81 -1
//spec_const int SC_SOFTWARE_WRAP_MODE_U_intensityTexture 82 -1
//spec_const int SC_SOFTWARE_WRAP_MODE_V_audioTex 83 -1
//spec_const int SC_SOFTWARE_WRAP_MODE_V_gradientTex 84 -1
//spec_const int SC_SOFTWARE_WRAP_MODE_V_intensityTexture 85 -1
//spec_const int audioTexLayout 86 0
//spec_const int gradientTexLayout 87 0
//spec_const int intensityTextureLayout 88 0
//spec_const int sc_DepthBufferMode 89 0
//spec_const int sc_RenderingSpace 90 -1
//spec_const int sc_ScreenTextureLayout 91 0
//spec_const int sc_ShaderCacheConstant 92 0
//spec_const int sc_SkinBonesCount 93 0
//spec_const int sc_StereoRenderingMode 94 0
//spec_const int sc_StereoRendering_IsClipDistanceEnabled 95 0
//spec_const int sc_StereoViewID 96 0
//SG_REFLECTION_END
#define SC_ENABLE_INSTANCED_RENDERING
#define sc_StereoRendering_Disabled 0
#define sc_StereoRendering_InstancedClipped 1
#define sc_StereoRendering_Multiview 2
#ifdef VERTEX_SHADER
#define scOutPos(clipPosition) gl_Position=clipPosition
#define MAIN main
#endif
#ifdef SC_ENABLE_INSTANCED_RENDERING
#ifndef sc_EnableInstancing
#define sc_EnableInstancing 1
#endif
#endif
#define mod(x,y) (x-y*floor((x+1e-6)/y))
#if __VERSION__<300
#define isinf(x) (x!=0.0&&x*2.0==x ? true : false)
#define isnan(x) (x>0.0||x<0.0||x==0.0 ? false : true)
#define inverse(M) M
#endif
#ifdef sc_EnableStereoClipDistance
#if defined(GL_APPLE_clip_distance)
#extension GL_APPLE_clip_distance : require
#elif defined(GL_EXT_clip_cull_distance)
#extension GL_EXT_clip_cull_distance : require
#else
#error Clip distance is requested but not supported by this device.
#endif
#endif
#ifdef sc_EnableMultiviewStereoRendering
#define sc_StereoRenderingMode sc_StereoRendering_Multiview
#define sc_NumStereoViews 2
#extension GL_OVR_multiview2 : require
#ifdef VERTEX_SHADER
#ifdef sc_EnableInstancingFallback
#define sc_GlobalInstanceID (sc_FallbackInstanceID*2+gl_InstanceID)
#else
#define sc_GlobalInstanceID gl_InstanceID
#endif
#define sc_LocalInstanceID sc_GlobalInstanceID
#define sc_StereoViewID int(gl_ViewID_OVR)
#endif
#elif defined(sc_EnableInstancedClippedStereoRendering)
#ifndef sc_EnableInstancing
#error Instanced-clipped stereo rendering requires enabled instancing.
#endif
#ifndef sc_EnableStereoClipDistance
#define sc_StereoRendering_IsClipDistanceEnabled 0
#else
#define sc_StereoRendering_IsClipDistanceEnabled 1
#endif
#define sc_StereoRenderingMode sc_StereoRendering_InstancedClipped
#define sc_NumStereoClipPlanes 1
#define sc_NumStereoViews 2
#ifdef VERTEX_SHADER
#ifdef sc_EnableInstancingFallback
#define sc_GlobalInstanceID (sc_FallbackInstanceID*2+gl_InstanceID)
#else
#define sc_GlobalInstanceID gl_InstanceID
#endif
#define sc_LocalInstanceID (sc_GlobalInstanceID/2)
#define sc_StereoViewID (sc_GlobalInstanceID%2)
#endif
#else
#define sc_StereoRenderingMode sc_StereoRendering_Disabled
#endif
#if defined(sc_EnableInstancing)&&defined(VERTEX_SHADER)
#ifdef GL_ARB_draw_instanced
#extension GL_ARB_draw_instanced : require
#define gl_InstanceID gl_InstanceIDARB
#endif
#ifdef GL_EXT_draw_instanced
#extension GL_EXT_draw_instanced : require
#define gl_InstanceID gl_InstanceIDEXT
#endif
#ifndef sc_InstanceID
#define sc_InstanceID gl_InstanceID
#endif
#ifndef sc_GlobalInstanceID
#ifdef sc_EnableInstancingFallback
#define sc_GlobalInstanceID (sc_FallbackInstanceID)
#define sc_LocalInstanceID (sc_FallbackInstanceID)
#else
#define sc_GlobalInstanceID gl_InstanceID
#define sc_LocalInstanceID gl_InstanceID
#endif
#endif
#endif
#ifndef GL_ES
#extension GL_EXT_gpu_shader4 : enable
#extension GL_ARB_shader_texture_lod : enable
#define precision
#define lowp
#define mediump
#define highp
#define sc_FragmentPrecision
#endif
#ifdef GL_ES
#ifdef sc_FramebufferFetch
#if defined(GL_EXT_shader_framebuffer_fetch)
#extension GL_EXT_shader_framebuffer_fetch : require
#elif defined(GL_ARM_shader_framebuffer_fetch)
#extension GL_ARM_shader_framebuffer_fetch : require
#else
#error Framebuffer fetch is requested but not supported by this device.
#endif
#endif
#ifdef GL_FRAGMENT_PRECISION_HIGH
#define sc_FragmentPrecision highp
#else
#define sc_FragmentPrecision mediump
#endif
#ifdef FRAGMENT_SHADER
precision highp int;
precision highp float;
#endif
#endif
#ifdef VERTEX_SHADER
#ifdef sc_EnableMultiviewStereoRendering
layout(num_views=sc_NumStereoViews) in;
#endif
#endif
#define SC_INT_FALLBACK_FLOAT int
#define SC_INTERPOLATION_FLAT flat
#define SC_INTERPOLATION_CENTROID centroid
#ifndef sc_NumStereoViews
#define sc_NumStereoViews 1
#endif
#ifndef sc_TextureRenderingLayout_Regular
#define sc_TextureRenderingLayout_Regular 0
#define sc_TextureRenderingLayout_StereoInstancedClipped 1
#define sc_TextureRenderingLayout_StereoMultiview 2
#endif
#if defined VERTEX_SHADER
struct sc_Vertex_t
{
vec4 position;
vec3 normal;
vec3 tangent;
vec2 texture0;
vec2 texture1;
};
#ifndef sc_StereoRenderingMode
#define sc_StereoRenderingMode 0
#endif
#ifndef sc_StereoViewID
#define sc_StereoViewID 0
#endif
#ifndef sc_RenderingSpace
#define sc_RenderingSpace -1
#endif
#ifndef sc_TAAEnabled
#define sc_TAAEnabled 0
#elif sc_TAAEnabled==1
#undef sc_TAAEnabled
#define sc_TAAEnabled 1
#endif
#ifndef sc_MotionVectorsPass
#define sc_MotionVectorsPass 0
#elif sc_MotionVectorsPass==1
#undef sc_MotionVectorsPass
#define sc_MotionVectorsPass 1
#endif
#ifndef sc_NumStereoViews
#define sc_NumStereoViews 1
#endif
#ifndef sc_StereoRendering_IsClipDistanceEnabled
#define sc_StereoRendering_IsClipDistanceEnabled 0
#endif
#ifndef sc_ShaderCacheConstant
#define sc_ShaderCacheConstant 0
#endif
#ifndef sc_SkinBonesCount
#define sc_SkinBonesCount 0
#endif
#ifndef sc_VertexBlending
#define sc_VertexBlending 0
#elif sc_VertexBlending==1
#undef sc_VertexBlending
#define sc_VertexBlending 1
#endif
#ifndef sc_VertexBlendingUseNormals
#define sc_VertexBlendingUseNormals 0
#elif sc_VertexBlendingUseNormals==1
#undef sc_VertexBlendingUseNormals
#define sc_VertexBlendingUseNormals 1
#endif
#ifndef sc_DepthBufferMode
#define sc_DepthBufferMode 0
#endif
struct sc_Camera_t
{
vec3 position;
float aspect;
vec2 clipPlanes;
};
#ifndef sc_Voxelization
#define sc_Voxelization 0
#elif sc_Voxelization==1
#undef sc_Voxelization
#define sc_Voxelization 1
#endif
#ifndef UseViewSpaceDepthVariant
#define UseViewSpaceDepthVariant 1
#elif UseViewSpaceDepthVariant==1
#undef UseViewSpaceDepthVariant
#define UseViewSpaceDepthVariant 1
#endif
#ifndef sc_OITDepthGatherPass
#define sc_OITDepthGatherPass 0
#elif sc_OITDepthGatherPass==1
#undef sc_OITDepthGatherPass
#define sc_OITDepthGatherPass 1
#endif
#ifndef sc_OITCompositingPass
#define sc_OITCompositingPass 0
#elif sc_OITCompositingPass==1
#undef sc_OITCompositingPass
#define sc_OITCompositingPass 1
#endif
#ifndef sc_OITDepthBoundsPass
#define sc_OITDepthBoundsPass 0
#elif sc_OITDepthBoundsPass==1
#undef sc_OITDepthBoundsPass
#define sc_OITDepthBoundsPass 1
#endif
#ifndef sc_ProjectiveShadowsReceiver
#define sc_ProjectiveShadowsReceiver 0
#elif sc_ProjectiveShadowsReceiver==1
#undef sc_ProjectiveShadowsReceiver
#define sc_ProjectiveShadowsReceiver 1
#endif
#ifndef sc_OutputBounds
#define sc_OutputBounds 0
#elif sc_OutputBounds==1
#undef sc_OutputBounds
#define sc_OutputBounds 1
#endif
#ifndef audioTexHasSwappedViews
#define audioTexHasSwappedViews 0
#elif audioTexHasSwappedViews==1
#undef audioTexHasSwappedViews
#define audioTexHasSwappedViews 1
#endif
#ifndef audioTexLayout
#define audioTexLayout 0
#endif
#ifndef SC_USE_UV_TRANSFORM_audioTex
#define SC_USE_UV_TRANSFORM_audioTex 0
#elif SC_USE_UV_TRANSFORM_audioTex==1
#undef SC_USE_UV_TRANSFORM_audioTex
#define SC_USE_UV_TRANSFORM_audioTex 1
#endif
#ifndef SC_SOFTWARE_WRAP_MODE_U_audioTex
#define SC_SOFTWARE_WRAP_MODE_U_audioTex -1
#endif
#ifndef SC_SOFTWARE_WRAP_MODE_V_audioTex
#define SC_SOFTWARE_WRAP_MODE_V_audioTex -1
#endif
#ifndef SC_USE_UV_MIN_MAX_audioTex
#define SC_USE_UV_MIN_MAX_audioTex 0
#elif SC_USE_UV_MIN_MAX_audioTex==1
#undef SC_USE_UV_MIN_MAX_audioTex
#define SC_USE_UV_MIN_MAX_audioTex 1
#endif
#ifndef SC_USE_CLAMP_TO_BORDER_audioTex
#define SC_USE_CLAMP_TO_BORDER_audioTex 0
#elif SC_USE_CLAMP_TO_BORDER_audioTex==1
#undef SC_USE_CLAMP_TO_BORDER_audioTex
#define SC_USE_CLAMP_TO_BORDER_audioTex 1
#endif
uniform mat4 sc_ModelMatrix;
uniform mat4 sc_ProjectorMatrix;
uniform vec2 sc_TAAJitterOffset;
uniform mat4 sc_ViewProjectionMatrixArray[sc_NumStereoViews];
uniform mat4 sc_PrevFrameViewProjectionMatrixArray[sc_NumStereoViews];
uniform mat4 sc_PrevFrameModelMatrix;
uniform mat4 sc_ModelMatrixInverse;
uniform int sc_FallbackInstanceID;
uniform vec4 sc_StereoClipPlanes[sc_NumStereoViews];
uniform vec4 sc_UniformConstants;
uniform vec4 sc_BoneMatrices[(sc_SkinBonesCount*3)+1];
uniform mat3 sc_SkinBonesNormalMatrices[sc_SkinBonesCount+1];
uniform vec4 weights0;
uniform vec4 weights1;
uniform mat4 sc_ProjectionMatrixInverseArray[sc_NumStereoViews];
uniform mat4 sc_ViewMatrixArray[sc_NumStereoViews];
uniform mat4 sc_ModelViewMatrixArray[sc_NumStereoViews];
uniform mat4 sc_ProjectionMatrixArray[sc_NumStereoViews];
uniform sc_Camera_t sc_Camera;
uniform vec4 voxelization_params_0;
uniform vec4 voxelization_params_frustum_lrbt;
uniform vec4 voxelization_params_frustum_nf;
uniform vec3 voxelization_params_camera_pos;
uniform mat4 sc_ModelMatrixVoxelization;
uniform mat3 sc_NormalMatrix;
uniform int PreviewEnabled;
uniform float sizeMultiplier;
uniform vec4 sc_GeometryInfo;
uniform float Port_RangeMinA_N012;
uniform float Port_RangeMaxB_N012;
uniform float Port_RangeMinB_N012;
uniform float Port_RangeMinA_N007;
uniform float Port_RangeMaxA_N007;
uniform float Port_RangeMaxB_N007;
uniform float Port_RangeMinB_N007;
uniform float Port_Value2_N005;
uniform mat3 audioTexTransform;
uniform vec4 audioTexUvMinMax;
uniform vec4 audioTexBorderColor;
uniform float Port_RangeMinA_N016;
uniform float Port_RangeMaxA_N016;
uniform float Port_RangeMaxB_N016;
uniform float Port_RangeMinB_N016;
uniform float Port_Value3_N008;
uniform sampler2D audioTex;
uniform sampler2DArray audioTexArrSC;
out vec4 varPosAndMotion;
out vec4 varNormalAndMotion;
out float varClipDistance;
flat out int varStereoViewID;
in vec4 boneData;
in vec3 blendShape0Pos;
in vec3 blendShape0Normal;
in vec3 blendShape1Pos;
in vec3 blendShape1Normal;
in vec3 blendShape2Pos;
in vec3 blendShape2Normal;
in vec3 blendShape3Pos;
in vec3 blendShape4Pos;
in vec3 blendShape5Pos;
in vec4 position;
in vec3 normal;
in vec4 tangent;
in vec2 texture0;
in vec2 texture1;
out vec4 varScreenPos;
out vec4 varTex01;
out vec4 varTangent;
out vec4 varColor;
in vec4 color;
out float varViewSpaceDepth;
out vec2 varShadowTex;
out vec4 PreviewVertexColor;
out float PreviewVertexSaved;
out float Interpolator_gInstanceRatio;
out vec2 varScreenTexturePos;
in vec3 positionNext;
in vec3 positionPrevious;
in vec4 strandProperties;
int sc_GetLocalInstanceIDInternal(int id)
{
#ifdef sc_LocalInstanceID
return sc_LocalInstanceID;
#else
return 0;
#endif
}
void blendTargetShapeWithNormal(inout sc_Vertex_t v,vec3 position_1,vec3 normal_1,float weight)
{
vec3 l9_0=v.position.xyz+(position_1*weight);
v=sc_Vertex_t(vec4(l9_0.x,l9_0.y,l9_0.z,v.position.w),v.normal,v.tangent,v.texture0,v.texture1);
v.normal+=(normal_1*weight);
}
void sc_BlendVertex(inout sc_Vertex_t v)
{
#if (sc_VertexBlending)
{
#if (sc_VertexBlendingUseNormals)
{
blendTargetShapeWithNormal(v,blendShape0Pos,blendShape0Normal,weights0.x);
blendTargetShapeWithNormal(v,blendShape1Pos,blendShape1Normal,weights0.y);
blendTargetShapeWithNormal(v,blendShape2Pos,blendShape2Normal,weights0.z);
}
#else
{
vec3 l9_0=v.position.xyz+(blendShape0Pos*weights0.x);
v=sc_Vertex_t(vec4(l9_0.x,l9_0.y,l9_0.z,v.position.w),v.normal,v.tangent,v.texture0,v.texture1);
vec3 l9_1=v.position.xyz+(blendShape1Pos*weights0.y);
v=sc_Vertex_t(vec4(l9_1.x,l9_1.y,l9_1.z,v.position.w),v.normal,v.tangent,v.texture0,v.texture1);
vec3 l9_2=v.position.xyz+(blendShape2Pos*weights0.z);
v=sc_Vertex_t(vec4(l9_2.x,l9_2.y,l9_2.z,v.position.w),v.normal,v.tangent,v.texture0,v.texture1);
vec3 l9_3=v.position.xyz+(blendShape3Pos*weights0.w);
v=sc_Vertex_t(vec4(l9_3.x,l9_3.y,l9_3.z,v.position.w),v.normal,v.tangent,v.texture0,v.texture1);
vec3 l9_4=v.position.xyz+(blendShape4Pos*weights1.x);
v=sc_Vertex_t(vec4(l9_4.x,l9_4.y,l9_4.z,v.position.w),v.normal,v.tangent,v.texture0,v.texture1);
vec3 l9_5=v.position.xyz+(blendShape5Pos*weights1.y);
v=sc_Vertex_t(vec4(l9_5.x,l9_5.y,l9_5.z,v.position.w),v.normal,v.tangent,v.texture0,v.texture1);
}
#endif
}
#endif
}
vec4 sc_GetBoneWeights()
{
vec4 l9_0;
#if (sc_SkinBonesCount>0)
{
vec4 l9_1=vec4(1.0,fract(boneData.yzw));
vec4 l9_2=l9_1;
l9_2.x=1.0-dot(l9_1.yzw,vec3(1.0));
l9_0=l9_2;
}
#else
{
l9_0=vec4(0.0);
}
#endif
return l9_0;
}
void sc_GetBoneMatrix(int index,out vec4 m0,out vec4 m1,out vec4 m2)
{
int l9_0=3*index;
m0=sc_BoneMatrices[l9_0];
m1=sc_BoneMatrices[l9_0+1];
m2=sc_BoneMatrices[l9_0+2];
}
vec3 skinVertexPosition(int i,vec4 v)
{
vec3 l9_0;
#if (sc_SkinBonesCount>0)
{
vec4 param_1;
vec4 param_2;
vec4 param_3;
sc_GetBoneMatrix(i,param_1,param_2,param_3);
l9_0=vec3(dot(v,param_1),dot(v,param_2),dot(v,param_3));
}
#else
{
l9_0=v.xyz;
}
#endif
return l9_0;
}
void sc_SkinVertex(inout sc_Vertex_t v)
{
#if (sc_SkinBonesCount>0)
{
vec4 l9_0=sc_GetBoneWeights();
int l9_1=int(boneData.x);
int l9_2=int(boneData.y);
int l9_3=int(boneData.z);
int l9_4=int(boneData.w);
float l9_5=l9_0.x;
float l9_6=l9_0.y;
float l9_7=l9_0.z;
float l9_8=l9_0.w;
vec3 l9_9=(((skinVertexPosition(l9_1,v.position)*l9_5)+(skinVertexPosition(l9_2,v.position)*l9_6))+(skinVertexPosition(l9_3,v.position)*l9_7))+(skinVertexPosition(l9_4,v.position)*l9_8);
v.position=vec4(l9_9.x,l9_9.y,l9_9.z,v.position.w);
v.normal=((((sc_SkinBonesNormalMatrices[l9_1]*v.normal)*l9_5)+((sc_SkinBonesNormalMatrices[l9_2]*v.normal)*l9_6))+((sc_SkinBonesNormalMatrices[l9_3]*v.normal)*l9_7))+((sc_SkinBonesNormalMatrices[l9_4]*v.normal)*l9_8);
v.tangent=((((sc_SkinBonesNormalMatrices[l9_1]*v.tangent)*l9_5)+((sc_SkinBonesNormalMatrices[l9_2]*v.tangent)*l9_6))+((sc_SkinBonesNormalMatrices[l9_3]*v.tangent)*l9_7))+((sc_SkinBonesNormalMatrices[l9_4]*v.tangent)*l9_8);
}
#endif
}
int sc_GetStereoViewIndex()
{
int l9_0;
#if (sc_StereoRenderingMode==0)
{
l9_0=0;
}
#else
{
l9_0=sc_StereoViewID;
}
#endif
return l9_0;
}
int audioTexGetStereoViewIndex()
{
int l9_0;
#if (audioTexHasSwappedViews)
{
l9_0=1-sc_GetStereoViewIndex();
}
#else
{
l9_0=sc_GetStereoViewIndex();
}
#endif
return l9_0;
}
void sc_SoftwareWrapEarly(inout float uv,int softwareWrapMode)
{
if (softwareWrapMode==1)
{
uv=fract(uv);
}
else
{
if (softwareWrapMode==2)
{
float l9_0=fract(uv);
uv=mix(l9_0,1.0-l9_0,clamp(step(0.25,fract((uv-l9_0)*0.5)),0.0,1.0));
}
}
}
void sc_ClampUV(inout float value,float minValue,float maxValue,bool useClampToBorder,inout float clampToBorderFactor)
{
float l9_0=clamp(value,minValue,maxValue);
float l9_1=step(abs(value-l9_0),9.9999997e-06);
clampToBorderFactor*=(l9_1+((1.0-float(useClampToBorder))*(1.0-l9_1)));
value=l9_0;
}
vec2 sc_TransformUV(vec2 uv,bool useUvTransform,mat3 uvTransform)
{
if (useUvTransform)
{
uv=vec2((uvTransform*vec3(uv,1.0)).xy);
}
return uv;
}
void sc_SoftwareWrapLate(inout float uv,int softwareWrapMode,bool useClampToBorder,inout float clampToBorderFactor)
{
if ((softwareWrapMode==0)||(softwareWrapMode==3))
{
sc_ClampUV(uv,0.0,1.0,useClampToBorder,clampToBorderFactor);
}
}
vec3 sc_SamplingCoordsViewToGlobal(vec2 uv,int renderingLayout,int viewIndex)
{
vec3 l9_0;
if (renderingLayout==0)
{
l9_0=vec3(uv,0.0);
}
else
{
vec3 l9_1;
if (renderingLayout==1)
{
l9_1=vec3(uv.x,(uv.y*0.5)+(0.5-(float(viewIndex)*0.5)),0.0);
}
else
{
l9_1=vec3(uv,float(viewIndex));
}
l9_0=l9_1;
}
return l9_0;
}
void sc_SetClipDistancePlatform(float dstClipDistance)
{
#if sc_StereoRenderingMode==sc_StereoRendering_InstancedClipped&&sc_StereoRendering_IsClipDistanceEnabled
gl_ClipDistance[0]=dstClipDistance;
#endif
}
void sc_SetClipDistance(float dstClipDistance)
{
#if (sc_StereoRendering_IsClipDistanceEnabled==1)
{
sc_SetClipDistancePlatform(dstClipDistance);
}
#else
{
varClipDistance=dstClipDistance;
}
#endif
}
void sc_SetClipDistance(vec4 clipPosition)
{
#if (sc_StereoRenderingMode==1)
{
sc_SetClipDistance(dot(clipPosition,sc_StereoClipPlanes[sc_StereoViewID]));
}
#endif
}
void sc_SetClipPosition(vec4 clipPosition)
{
#if (sc_ShaderCacheConstant!=0)
{
clipPosition.x+=(sc_UniformConstants.x*float(sc_ShaderCacheConstant));
}
#endif
#if (sc_StereoRenderingMode>0)
{
varStereoViewID=sc_StereoViewID;
}
#endif
sc_SetClipDistance(clipPosition);
gl_Position=clipPosition;
}
mat4 createVoxelOrthoMatrix(float left,float right,float bottom,float top,float near,float far)
{
return mat4(vec4(2.0/(right-left),0.0,0.0,(-(right+left))/(right-left)),vec4(0.0,2.0/(top-bottom),0.0,(-(top+bottom))/(top-bottom)),vec4(0.0,0.0,(-2.0)/(far-near),(-(far+near))/(far-near)),vec4(0.0,0.0,0.0,1.0));
}
void main()
{
PreviewVertexColor=vec4(0.5);
PreviewVertexSaved=0.0;
int l9_0=sc_GetLocalInstanceIDInternal(sc_FallbackInstanceID);
sc_Vertex_t l9_1=sc_Vertex_t(position,normal,tangent.xyz,texture0,texture1);
sc_BlendVertex(l9_1);
sc_SkinVertex(l9_1);
#if (sc_RenderingSpace==3)
{
varPosAndMotion=vec4(vec3(0.0).x,vec3(0.0).y,vec3(0.0).z,varPosAndMotion.w);
varNormalAndMotion=vec4(l9_1.normal.x,l9_1.normal.y,l9_1.normal.z,varNormalAndMotion.w);
varTangent=vec4(l9_1.tangent.x,l9_1.tangent.y,l9_1.tangent.z,varTangent.w);
}
#else
{
#if (sc_RenderingSpace==4)
{
varPosAndMotion=vec4(vec3(0.0).x,vec3(0.0).y,vec3(0.0).z,varPosAndMotion.w);
varNormalAndMotion=vec4(l9_1.normal.x,l9_1.normal.y,l9_1.normal.z,varNormalAndMotion.w);
varTangent=vec4(l9_1.tangent.x,l9_1.tangent.y,l9_1.tangent.z,varTangent.w);
}
#else
{
#if (sc_RenderingSpace==2)
{
varPosAndMotion=vec4(l9_1.position.x,l9_1.position.y,l9_1.position.z,varPosAndMotion.w);
varNormalAndMotion=vec4(l9_1.normal.x,l9_1.normal.y,l9_1.normal.z,varNormalAndMotion.w);
varTangent=vec4(l9_1.tangent.x,l9_1.tangent.y,l9_1.tangent.z,varTangent.w);
}
#else
{
#if (sc_RenderingSpace==1)
{
vec4 l9_2=sc_ModelMatrix*l9_1.position;
varPosAndMotion=vec4(l9_2.x,l9_2.y,l9_2.z,varPosAndMotion.w);
vec3 l9_3=sc_NormalMatrix*l9_1.normal;
varNormalAndMotion=vec4(l9_3.x,l9_3.y,l9_3.z,varNormalAndMotion.w);
vec3 l9_4=sc_NormalMatrix*l9_1.tangent;
varTangent=vec4(l9_4.x,l9_4.y,l9_4.z,varTangent.w);
}
#endif
}
#endif
}
#endif
}
#endif
bool l9_5=PreviewEnabled==1;
vec2 l9_6;
if (l9_5)
{
vec2 l9_7=l9_1.texture0;
l9_7.x=1.0-l9_1.texture0.x;
l9_6=l9_7;
}
else
{
l9_6=l9_1.texture0;
}
varColor=color;
bool l9_8=sc_GeometryInfo.y>1.0;
float l9_9;
if (l9_8)
{
l9_9=float(l9_0)/(sc_GeometryInfo.y-1.0);
}
else
{
l9_9=0.0;
}
float l9_10=float(l9_0);
float l9_11;
if (l9_8)
{
l9_11=l9_10/(sc_GeometryInfo.y-1.0);
}
else
{
l9_11=0.0;
}
vec4 l9_12;
#if (audioTexLayout==2)
{
bool l9_13=(int(SC_USE_CLAMP_TO_BORDER_audioTex)!=0)&&(!(int(SC_USE_UV_MIN_MAX_audioTex)!=0));
float l9_14=l9_11;
sc_SoftwareWrapEarly(l9_14,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).x);
float l9_15=l9_14;
float l9_16=Port_Value2_N005;
sc_SoftwareWrapEarly(l9_16,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).y);
float l9_17=l9_16;
vec2 l9_18;
float l9_19;
#if (SC_USE_UV_MIN_MAX_audioTex)
{
bool l9_20;
#if (SC_USE_CLAMP_TO_BORDER_audioTex)
{
l9_20=ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).x==3;
}
#else
{
l9_20=(int(SC_USE_CLAMP_TO_BORDER_audioTex)!=0);
}
#endif
float l9_21=l9_15;
float l9_22=1.0;
sc_ClampUV(l9_21,audioTexUvMinMax.x,audioTexUvMinMax.z,l9_20,l9_22);
float l9_23=l9_21;
float l9_24=l9_22;
bool l9_25;
#if (SC_USE_CLAMP_TO_BORDER_audioTex)
{
l9_25=ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).y==3;
}
#else
{
l9_25=(int(SC_USE_CLAMP_TO_BORDER_audioTex)!=0);
}
#endif
float l9_26=l9_17;
float l9_27=l9_24;
sc_ClampUV(l9_26,audioTexUvMinMax.y,audioTexUvMinMax.w,l9_25,l9_27);
l9_19=l9_27;
l9_18=vec2(l9_23,l9_26);
}
#else
{
l9_19=1.0;
l9_18=vec2(l9_15,l9_17);
}
#endif
vec2 l9_28=sc_TransformUV(l9_18,(int(SC_USE_UV_TRANSFORM_audioTex)!=0),audioTexTransform);
float l9_29=l9_28.x;
float l9_30=l9_19;
sc_SoftwareWrapLate(l9_29,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).x,l9_13,l9_30);
float l9_31=l9_28.y;
float l9_32=l9_30;
sc_SoftwareWrapLate(l9_31,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).y,l9_13,l9_32);
float l9_33=l9_32;
vec3 l9_34=sc_SamplingCoordsViewToGlobal(vec2(l9_29,l9_31),audioTexLayout,audioTexGetStereoViewIndex());
vec4 l9_35=textureLod(audioTexArrSC,l9_34,0.0);
vec4 l9_36;
#if (SC_USE_CLAMP_TO_BORDER_audioTex)
{
l9_36=mix(audioTexBorderColor,l9_35,vec4(l9_33));
}
#else
{
l9_36=l9_35;
}
#endif
l9_12=l9_36;
}
#else
{
bool l9_37=(int(SC_USE_CLAMP_TO_BORDER_audioTex)!=0)&&(!(int(SC_USE_UV_MIN_MAX_audioTex)!=0));
float l9_38=l9_11;
sc_SoftwareWrapEarly(l9_38,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).x);
float l9_39=l9_38;
float l9_40=Port_Value2_N005;
sc_SoftwareWrapEarly(l9_40,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).y);
float l9_41=l9_40;
vec2 l9_42;
float l9_43;
#if (SC_USE_UV_MIN_MAX_audioTex)
{
bool l9_44;
#if (SC_USE_CLAMP_TO_BORDER_audioTex)
{
l9_44=ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).x==3;
}
#else
{
l9_44=(int(SC_USE_CLAMP_TO_BORDER_audioTex)!=0);
}
#endif
float l9_45=l9_39;
float l9_46=1.0;
sc_ClampUV(l9_45,audioTexUvMinMax.x,audioTexUvMinMax.z,l9_44,l9_46);
float l9_47=l9_45;
float l9_48=l9_46;
bool l9_49;
#if (SC_USE_CLAMP_TO_BORDER_audioTex)
{
l9_49=ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).y==3;
}
#else
{
l9_49=(int(SC_USE_CLAMP_TO_BORDER_audioTex)!=0);
}
#endif
float l9_50=l9_41;
float l9_51=l9_48;
sc_ClampUV(l9_50,audioTexUvMinMax.y,audioTexUvMinMax.w,l9_49,l9_51);
l9_43=l9_51;
l9_42=vec2(l9_47,l9_50);
}
#else
{
l9_43=1.0;
l9_42=vec2(l9_39,l9_41);
}
#endif
vec2 l9_52=sc_TransformUV(l9_42,(int(SC_USE_UV_TRANSFORM_audioTex)!=0),audioTexTransform);
float l9_53=l9_52.x;
float l9_54=l9_43;
sc_SoftwareWrapLate(l9_53,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).x,l9_37,l9_54);
float l9_55=l9_52.y;
float l9_56=l9_54;
sc_SoftwareWrapLate(l9_55,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).y,l9_37,l9_56);
float l9_57=l9_56;
vec3 l9_58=sc_SamplingCoordsViewToGlobal(vec2(l9_53,l9_55),audioTexLayout,audioTexGetStereoViewIndex());
vec4 l9_59=textureLod(audioTex,l9_58.xy,0.0);
vec4 l9_60;
#if (SC_USE_CLAMP_TO_BORDER_audioTex)
{
l9_60=mix(audioTexBorderColor,l9_59,vec4(l9_57));
}
#else
{
l9_60=l9_59;
}
#endif
l9_12=l9_60;
}
#endif
vec3 l9_61;
vec3 l9_62;
vec3 l9_63;
if (l9_5)
{
l9_63=varTangent.xyz;
l9_62=varNormalAndMotion.xyz;
l9_61=varPosAndMotion.xyz;
}
else
{
l9_63=varTangent.xyz;
l9_62=varNormalAndMotion.xyz;
l9_61=(sc_ModelMatrix*vec4(vec3((((((((l9_10-Port_RangeMinA_N012)/((sc_GeometryInfo.y-Port_RangeMinA_N012)+1e-06))*(Port_RangeMaxB_N012-Port_RangeMinB_N012))+Port_RangeMinB_N012)-Port_RangeMinA_N007)/((Port_RangeMaxA_N007-Port_RangeMinA_N007)+1e-06))*(Port_RangeMaxB_N007-Port_RangeMinB_N007))+Port_RangeMinB_N007,(((l9_12.x-Port_RangeMinA_N016)/((Port_RangeMaxA_N016-Port_RangeMinA_N016)+1e-06))*(Port_RangeMaxB_N016-Port_RangeMinB_N016))+Port_RangeMinB_N016,Port_Value3_N008)+((sc_ModelMatrixInverse*vec4(varPosAndMotion.xyz,1.0)).xyz*vec3(sizeMultiplier/sc_GeometryInfo.y)),1.0)).xyz;
}
varPosAndMotion=vec4(l9_61.x,l9_61.y,l9_61.z,varPosAndMotion.w);
vec3 l9_64=normalize(l9_62);
varNormalAndMotion=vec4(l9_64.x,l9_64.y,l9_64.z,varNormalAndMotion.w);
vec3 l9_65=normalize(l9_63);
varTangent=vec4(l9_65.x,l9_65.y,l9_65.z,varTangent.w);
varTangent.w=tangent.w;
#if (UseViewSpaceDepthVariant&&((sc_OITDepthGatherPass||sc_OITCompositingPass)||sc_OITDepthBoundsPass))
{
vec4 l9_66;
#if (sc_RenderingSpace==3)
{
l9_66=sc_ProjectionMatrixInverseArray[sc_GetStereoViewIndex()]*l9_1.position;
}
#else
{
vec4 l9_67;
#if (sc_RenderingSpace==2)
{
l9_67=sc_ViewMatrixArray[sc_GetStereoViewIndex()]*l9_1.position;
}
#else
{
vec4 l9_68;
#if (sc_RenderingSpace==1)
{
l9_68=sc_ModelViewMatrixArray[sc_GetStereoViewIndex()]*l9_1.position;
}
#else
{
l9_68=l9_1.position;
}
#endif
l9_67=l9_68;
}
#endif
l9_66=l9_67;
}
#endif
varViewSpaceDepth=-l9_66.z;
}
#endif
vec4 l9_69;
#if (sc_RenderingSpace==3)
{
l9_69=l9_1.position;
}
#else
{
vec4 l9_70;
#if (sc_RenderingSpace==4)
{
l9_70=(sc_ModelViewMatrixArray[sc_GetStereoViewIndex()]*l9_1.position)*vec4(1.0/sc_Camera.aspect,1.0,1.0,1.0);
}
#else
{
vec4 l9_71;
#if (sc_RenderingSpace==2)
{
l9_71=sc_ViewProjectionMatrixArray[sc_GetStereoViewIndex()]*vec4(varPosAndMotion.xyz,1.0);
}
#else
{
vec4 l9_72;
#if (sc_RenderingSpace==1)
{
l9_72=sc_ViewProjectionMatrixArray[sc_GetStereoViewIndex()]*vec4(varPosAndMotion.xyz,1.0);
}
#else
{
l9_72=vec4(0.0);
}
#endif
l9_71=l9_72;
}
#endif
l9_70=l9_71;
}
#endif
l9_69=l9_70;
}
#endif
varTex01=vec4(l9_6,l9_1.texture1);
#if (sc_ProjectiveShadowsReceiver)
{
vec4 l9_73;
#if (sc_RenderingSpace==1)
{
l9_73=sc_ModelMatrix*l9_1.position;
}
#else
{
l9_73=l9_1.position;
}
#endif
vec4 l9_74=sc_ProjectorMatrix*l9_73;
varShadowTex=((l9_74.xy/vec2(l9_74.w))*0.5)+vec2(0.5);
}
#endif
vec4 l9_75;
#if (sc_DepthBufferMode==1)
{
vec4 l9_76;
if (sc_ProjectionMatrixArray[sc_GetStereoViewIndex()][2].w!=0.0)
{
vec4 l9_77=l9_69;
l9_77.z=((log2(max(sc_Camera.clipPlanes.x,1.0+l9_69.w))*(2.0/log2(sc_Camera.clipPlanes.y+1.0)))-1.0)*l9_69.w;
l9_76=l9_77;
}
else
{
l9_76=l9_69;
}
l9_75=l9_76;
}
#else
{
l9_75=l9_69;
}
#endif
vec4 l9_78;
#if (sc_TAAEnabled)
{
vec2 l9_79=l9_75.xy+(sc_TAAJitterOffset*l9_75.w);
l9_78=vec4(l9_79.x,l9_79.y,l9_75.z,l9_75.w);
}
#else
{
l9_78=l9_75;
}
#endif
sc_SetClipPosition(l9_78);
#if (sc_Voxelization)
{
sc_Vertex_t l9_80=sc_Vertex_t(l9_1.position,l9_1.normal,l9_1.tangent,l9_6,l9_1.texture1);
sc_BlendVertex(l9_80);
sc_SkinVertex(l9_80);
int l9_81=sc_GetLocalInstanceIDInternal(sc_FallbackInstanceID);
int l9_82=int(voxelization_params_0.w);
vec4 l9_83=createVoxelOrthoMatrix(voxelization_params_frustum_lrbt.x,voxelization_params_frustum_lrbt.y,voxelization_params_frustum_lrbt.z,voxelization_params_frustum_lrbt.w,voxelization_params_frustum_nf.x,voxelization_params_frustum_nf.y)*vec4(((sc_ModelMatrixVoxelization*l9_80.position).xyz+vec3(float(l9_81%l9_82)*voxelization_params_0.y,float(l9_81/l9_82)*voxelization_params_0.y,(float(l9_81)*(voxelization_params_0.y/voxelization_params_0.z))+voxelization_params_frustum_nf.x))-voxelization_params_camera_pos,1.0);
l9_83.w=1.0;
varScreenPos=l9_83;
sc_SetClipPosition(l9_83*1.0);
}
#else
{
#if (sc_OutputBounds)
{
sc_Vertex_t l9_84=sc_Vertex_t(l9_1.position,l9_1.normal,l9_1.tangent,l9_6,l9_1.texture1);
sc_BlendVertex(l9_84);
sc_SkinVertex(l9_84);
vec2 l9_85=((l9_84.position.xy/vec2(l9_84.position.w))*0.5)+vec2(0.5);
varTex01=vec4(l9_85.x,l9_85.y,varTex01.z,varTex01.w);
vec4 l9_86=sc_ModelMatrixVoxelization*l9_84.position;
vec3 l9_87=l9_86.xyz-voxelization_params_camera_pos;
varPosAndMotion=vec4(l9_87.x,l9_87.y,l9_87.z,varPosAndMotion.w);
vec3 l9_88=normalize(l9_84.normal);
varNormalAndMotion=vec4(l9_88.x,l9_88.y,l9_88.z,varNormalAndMotion.w);
vec4 l9_89=createVoxelOrthoMatrix(voxelization_params_frustum_lrbt.x,voxelization_params_frustum_lrbt.y,voxelization_params_frustum_lrbt.z,voxelization_params_frustum_lrbt.w,voxelization_params_frustum_nf.x,voxelization_params_frustum_nf.y)*vec4(l9_87.x,l9_87.y,l9_87.z,l9_86.w);
vec4 l9_90=vec4(l9_89.x,l9_89.y,l9_89.z,vec4(0.0).w);
l9_90.w=1.0;
varScreenPos=l9_90;
sc_SetClipPosition(l9_90*1.0);
}
#endif
}
#endif
Interpolator_gInstanceRatio=l9_9;
vec4 l9_91=varPosAndMotion;
#if (sc_MotionVectorsPass)
{
vec4 l9_92=vec4(l9_91.xyz,1.0);
#if (sc_MotionVectorsPass)
{
vec4 l9_93=sc_ViewProjectionMatrixArray[sc_GetStereoViewIndex()]*l9_92;
vec4 l9_94=sc_PrevFrameViewProjectionMatrixArray[sc_GetStereoViewIndex()]*vec4(((sc_PrevFrameModelMatrix*sc_ModelMatrixInverse)*l9_92).xyz,1.0);
vec2 l9_95=((l9_93.xy/vec2(l9_93.w)).xy-(l9_94.xy/vec2(l9_94.w)).xy)*0.5;
varPosAndMotion.w=l9_95.x;
varNormalAndMotion.w=l9_95.y;
}
#endif
}
#endif
}
#elif defined FRAGMENT_SHADER // #if defined VERTEX_SHADER
#ifndef sc_FramebufferFetch
#define sc_FramebufferFetch 0
#elif sc_FramebufferFetch==1
#undef sc_FramebufferFetch
#define sc_FramebufferFetch 1
#endif
#ifndef sc_StereoRenderingMode
#define sc_StereoRenderingMode 0
#endif
#ifndef sc_ScreenTextureHasSwappedViews
#define sc_ScreenTextureHasSwappedViews 0
#elif sc_ScreenTextureHasSwappedViews==1
#undef sc_ScreenTextureHasSwappedViews
#define sc_ScreenTextureHasSwappedViews 1
#endif
#ifndef sc_ScreenTextureLayout
#define sc_ScreenTextureLayout 0
#endif
#ifndef sc_BlendMode_Normal
#define sc_BlendMode_Normal 0
#elif sc_BlendMode_Normal==1
#undef sc_BlendMode_Normal
#define sc_BlendMode_Normal 1
#endif
#ifndef sc_BlendMode_AlphaToCoverage
#define sc_BlendMode_AlphaToCoverage 0
#elif sc_BlendMode_AlphaToCoverage==1
#undef sc_BlendMode_AlphaToCoverage
#define sc_BlendMode_AlphaToCoverage 1
#endif
#ifndef sc_BlendMode_PremultipliedAlphaHardware
#define sc_BlendMode_PremultipliedAlphaHardware 0
#elif sc_BlendMode_PremultipliedAlphaHardware==1
#undef sc_BlendMode_PremultipliedAlphaHardware
#define sc_BlendMode_PremultipliedAlphaHardware 1
#endif
#ifndef sc_BlendMode_PremultipliedAlphaAuto
#define sc_BlendMode_PremultipliedAlphaAuto 0
#elif sc_BlendMode_PremultipliedAlphaAuto==1
#undef sc_BlendMode_PremultipliedAlphaAuto
#define sc_BlendMode_PremultipliedAlphaAuto 1
#endif
#ifndef sc_BlendMode_PremultipliedAlpha
#define sc_BlendMode_PremultipliedAlpha 0
#elif sc_BlendMode_PremultipliedAlpha==1
#undef sc_BlendMode_PremultipliedAlpha
#define sc_BlendMode_PremultipliedAlpha 1
#endif
#ifndef sc_BlendMode_AddWithAlphaFactor
#define sc_BlendMode_AddWithAlphaFactor 0
#elif sc_BlendMode_AddWithAlphaFactor==1
#undef sc_BlendMode_AddWithAlphaFactor
#define sc_BlendMode_AddWithAlphaFactor 1
#endif
#ifndef sc_BlendMode_AlphaTest
#define sc_BlendMode_AlphaTest 0
#elif sc_BlendMode_AlphaTest==1
#undef sc_BlendMode_AlphaTest
#define sc_BlendMode_AlphaTest 1
#endif
#ifndef sc_BlendMode_Multiply
#define sc_BlendMode_Multiply 0
#elif sc_BlendMode_Multiply==1
#undef sc_BlendMode_Multiply
#define sc_BlendMode_Multiply 1
#endif
#ifndef sc_BlendMode_MultiplyOriginal
#define sc_BlendMode_MultiplyOriginal 0
#elif sc_BlendMode_MultiplyOriginal==1
#undef sc_BlendMode_MultiplyOriginal
#define sc_BlendMode_MultiplyOriginal 1
#endif
#ifndef sc_BlendMode_ColoredGlass
#define sc_BlendMode_ColoredGlass 0
#elif sc_BlendMode_ColoredGlass==1
#undef sc_BlendMode_ColoredGlass
#define sc_BlendMode_ColoredGlass 1
#endif
#ifndef sc_BlendMode_Add
#define sc_BlendMode_Add 0
#elif sc_BlendMode_Add==1
#undef sc_BlendMode_Add
#define sc_BlendMode_Add 1
#endif
#ifndef sc_BlendMode_Screen
#define sc_BlendMode_Screen 0
#elif sc_BlendMode_Screen==1
#undef sc_BlendMode_Screen
#define sc_BlendMode_Screen 1
#endif
#ifndef sc_BlendMode_Min
#define sc_BlendMode_Min 0
#elif sc_BlendMode_Min==1
#undef sc_BlendMode_Min
#define sc_BlendMode_Min 1
#endif
#ifndef sc_BlendMode_Max
#define sc_BlendMode_Max 0
#elif sc_BlendMode_Max==1
#undef sc_BlendMode_Max
#define sc_BlendMode_Max 1
#endif
#ifndef sc_MotionVectorsPass
#define sc_MotionVectorsPass 0
#elif sc_MotionVectorsPass==1
#undef sc_MotionVectorsPass
#define sc_MotionVectorsPass 1
#endif
#ifndef sc_StereoRendering_IsClipDistanceEnabled
#define sc_StereoRendering_IsClipDistanceEnabled 0
#endif
#ifndef sc_ShaderCacheConstant
#define sc_ShaderCacheConstant 0
#endif
#ifndef sc_FramebufferFetch
#define sc_FramebufferFetch 0
#elif sc_FramebufferFetch==1
#undef sc_FramebufferFetch
#define sc_FramebufferFetch 1
#endif
#ifndef intensityTextureHasSwappedViews
#define intensityTextureHasSwappedViews 0
#elif intensityTextureHasSwappedViews==1
#undef intensityTextureHasSwappedViews
#define intensityTextureHasSwappedViews 1
#endif
#ifndef BLEND_MODE_REALISTIC
#define BLEND_MODE_REALISTIC 0
#elif BLEND_MODE_REALISTIC==1
#undef BLEND_MODE_REALISTIC
#define BLEND_MODE_REALISTIC 1
#endif
#ifndef BLEND_MODE_FORGRAY
#define BLEND_MODE_FORGRAY 0
#elif BLEND_MODE_FORGRAY==1
#undef BLEND_MODE_FORGRAY
#define BLEND_MODE_FORGRAY 1
#endif
#ifndef BLEND_MODE_NOTBRIGHT
#define BLEND_MODE_NOTBRIGHT 0
#elif BLEND_MODE_NOTBRIGHT==1
#undef BLEND_MODE_NOTBRIGHT
#define BLEND_MODE_NOTBRIGHT 1
#endif
#ifndef BLEND_MODE_DIVISION
#define BLEND_MODE_DIVISION 0
#elif BLEND_MODE_DIVISION==1
#undef BLEND_MODE_DIVISION
#define BLEND_MODE_DIVISION 1
#endif
#ifndef BLEND_MODE_BRIGHT
#define BLEND_MODE_BRIGHT 0
#elif BLEND_MODE_BRIGHT==1
#undef BLEND_MODE_BRIGHT
#define BLEND_MODE_BRIGHT 1
#endif
#ifndef BLEND_MODE_INTENSE
#define BLEND_MODE_INTENSE 0
#elif BLEND_MODE_INTENSE==1
#undef BLEND_MODE_INTENSE
#define BLEND_MODE_INTENSE 1
#endif
#ifndef intensityTextureLayout
#define intensityTextureLayout 0
#endif
#ifndef SC_USE_UV_TRANSFORM_intensityTexture
#define SC_USE_UV_TRANSFORM_intensityTexture 0
#elif SC_USE_UV_TRANSFORM_intensityTexture==1
#undef SC_USE_UV_TRANSFORM_intensityTexture
#define SC_USE_UV_TRANSFORM_intensityTexture 1
#endif
#ifndef SC_SOFTWARE_WRAP_MODE_U_intensityTexture
#define SC_SOFTWARE_WRAP_MODE_U_intensityTexture -1
#endif
#ifndef SC_SOFTWARE_WRAP_MODE_V_intensityTexture
#define SC_SOFTWARE_WRAP_MODE_V_intensityTexture -1
#endif
#ifndef SC_USE_UV_MIN_MAX_intensityTexture
#define SC_USE_UV_MIN_MAX_intensityTexture 0
#elif SC_USE_UV_MIN_MAX_intensityTexture==1
#undef SC_USE_UV_MIN_MAX_intensityTexture
#define SC_USE_UV_MIN_MAX_intensityTexture 1
#endif
#ifndef SC_USE_CLAMP_TO_BORDER_intensityTexture
#define SC_USE_CLAMP_TO_BORDER_intensityTexture 0
#elif SC_USE_CLAMP_TO_BORDER_intensityTexture==1
#undef SC_USE_CLAMP_TO_BORDER_intensityTexture
#define SC_USE_CLAMP_TO_BORDER_intensityTexture 1
#endif
#ifndef BLEND_MODE_LIGHTEN
#define BLEND_MODE_LIGHTEN 0
#elif BLEND_MODE_LIGHTEN==1
#undef BLEND_MODE_LIGHTEN
#define BLEND_MODE_LIGHTEN 1
#endif
#ifndef BLEND_MODE_DARKEN
#define BLEND_MODE_DARKEN 0
#elif BLEND_MODE_DARKEN==1
#undef BLEND_MODE_DARKEN
#define BLEND_MODE_DARKEN 1
#endif
#ifndef BLEND_MODE_DIVIDE
#define BLEND_MODE_DIVIDE 0
#elif BLEND_MODE_DIVIDE==1
#undef BLEND_MODE_DIVIDE
#define BLEND_MODE_DIVIDE 1
#endif
#ifndef BLEND_MODE_AVERAGE
#define BLEND_MODE_AVERAGE 0
#elif BLEND_MODE_AVERAGE==1
#undef BLEND_MODE_AVERAGE
#define BLEND_MODE_AVERAGE 1
#endif
#ifndef BLEND_MODE_SUBTRACT
#define BLEND_MODE_SUBTRACT 0
#elif BLEND_MODE_SUBTRACT==1
#undef BLEND_MODE_SUBTRACT
#define BLEND_MODE_SUBTRACT 1
#endif
#ifndef BLEND_MODE_DIFFERENCE
#define BLEND_MODE_DIFFERENCE 0
#elif BLEND_MODE_DIFFERENCE==1
#undef BLEND_MODE_DIFFERENCE
#define BLEND_MODE_DIFFERENCE 1
#endif
#ifndef BLEND_MODE_NEGATION
#define BLEND_MODE_NEGATION 0
#elif BLEND_MODE_NEGATION==1
#undef BLEND_MODE_NEGATION
#define BLEND_MODE_NEGATION 1
#endif
#ifndef BLEND_MODE_EXCLUSION
#define BLEND_MODE_EXCLUSION 0
#elif BLEND_MODE_EXCLUSION==1
#undef BLEND_MODE_EXCLUSION
#define BLEND_MODE_EXCLUSION 1
#endif
#ifndef BLEND_MODE_OVERLAY
#define BLEND_MODE_OVERLAY 0
#elif BLEND_MODE_OVERLAY==1
#undef BLEND_MODE_OVERLAY
#define BLEND_MODE_OVERLAY 1
#endif
#ifndef BLEND_MODE_SOFT_LIGHT
#define BLEND_MODE_SOFT_LIGHT 0
#elif BLEND_MODE_SOFT_LIGHT==1
#undef BLEND_MODE_SOFT_LIGHT
#define BLEND_MODE_SOFT_LIGHT 1
#endif
#ifndef BLEND_MODE_HARD_LIGHT
#define BLEND_MODE_HARD_LIGHT 0
#elif BLEND_MODE_HARD_LIGHT==1
#undef BLEND_MODE_HARD_LIGHT
#define BLEND_MODE_HARD_LIGHT 1
#endif
#ifndef BLEND_MODE_COLOR_DODGE
#define BLEND_MODE_COLOR_DODGE 0
#elif BLEND_MODE_COLOR_DODGE==1
#undef BLEND_MODE_COLOR_DODGE
#define BLEND_MODE_COLOR_DODGE 1
#endif
#ifndef BLEND_MODE_COLOR_BURN
#define BLEND_MODE_COLOR_BURN 0
#elif BLEND_MODE_COLOR_BURN==1
#undef BLEND_MODE_COLOR_BURN
#define BLEND_MODE_COLOR_BURN 1
#endif
#ifndef BLEND_MODE_LINEAR_LIGHT
#define BLEND_MODE_LINEAR_LIGHT 0
#elif BLEND_MODE_LINEAR_LIGHT==1
#undef BLEND_MODE_LINEAR_LIGHT
#define BLEND_MODE_LINEAR_LIGHT 1
#endif
#ifndef BLEND_MODE_VIVID_LIGHT
#define BLEND_MODE_VIVID_LIGHT 0
#elif BLEND_MODE_VIVID_LIGHT==1
#undef BLEND_MODE_VIVID_LIGHT
#define BLEND_MODE_VIVID_LIGHT 1
#endif
#ifndef BLEND_MODE_PIN_LIGHT
#define BLEND_MODE_PIN_LIGHT 0
#elif BLEND_MODE_PIN_LIGHT==1
#undef BLEND_MODE_PIN_LIGHT
#define BLEND_MODE_PIN_LIGHT 1
#endif
#ifndef BLEND_MODE_HARD_MIX
#define BLEND_MODE_HARD_MIX 0
#elif BLEND_MODE_HARD_MIX==1
#undef BLEND_MODE_HARD_MIX
#define BLEND_MODE_HARD_MIX 1
#endif
#ifndef BLEND_MODE_HARD_REFLECT
#define BLEND_MODE_HARD_REFLECT 0
#elif BLEND_MODE_HARD_REFLECT==1
#undef BLEND_MODE_HARD_REFLECT
#define BLEND_MODE_HARD_REFLECT 1
#endif
#ifndef BLEND_MODE_HARD_GLOW
#define BLEND_MODE_HARD_GLOW 0
#elif BLEND_MODE_HARD_GLOW==1
#undef BLEND_MODE_HARD_GLOW
#define BLEND_MODE_HARD_GLOW 1
#endif
#ifndef BLEND_MODE_HARD_PHOENIX
#define BLEND_MODE_HARD_PHOENIX 0
#elif BLEND_MODE_HARD_PHOENIX==1
#undef BLEND_MODE_HARD_PHOENIX
#define BLEND_MODE_HARD_PHOENIX 1
#endif
#ifndef BLEND_MODE_HUE
#define BLEND_MODE_HUE 0
#elif BLEND_MODE_HUE==1
#undef BLEND_MODE_HUE
#define BLEND_MODE_HUE 1
#endif
#ifndef BLEND_MODE_SATURATION
#define BLEND_MODE_SATURATION 0
#elif BLEND_MODE_SATURATION==1
#undef BLEND_MODE_SATURATION
#define BLEND_MODE_SATURATION 1
#endif
#ifndef BLEND_MODE_COLOR
#define BLEND_MODE_COLOR 0
#elif BLEND_MODE_COLOR==1
#undef BLEND_MODE_COLOR
#define BLEND_MODE_COLOR 1
#endif
#ifndef BLEND_MODE_LUMINOSITY
#define BLEND_MODE_LUMINOSITY 0
#elif BLEND_MODE_LUMINOSITY==1
#undef BLEND_MODE_LUMINOSITY
#define BLEND_MODE_LUMINOSITY 1
#endif
#ifndef sc_SkinBonesCount
#define sc_SkinBonesCount 0
#endif
#ifndef UseViewSpaceDepthVariant
#define UseViewSpaceDepthVariant 1
#elif UseViewSpaceDepthVariant==1
#undef UseViewSpaceDepthVariant
#define UseViewSpaceDepthVariant 1
#endif
#ifndef sc_OITDepthGatherPass
#define sc_OITDepthGatherPass 0
#elif sc_OITDepthGatherPass==1
#undef sc_OITDepthGatherPass
#define sc_OITDepthGatherPass 1
#endif
#ifndef sc_OITCompositingPass
#define sc_OITCompositingPass 0
#elif sc_OITCompositingPass==1
#undef sc_OITCompositingPass
#define sc_OITCompositingPass 1
#endif
#ifndef sc_OITDepthBoundsPass
#define sc_OITDepthBoundsPass 0
#elif sc_OITDepthBoundsPass==1
#undef sc_OITDepthBoundsPass
#define sc_OITDepthBoundsPass 1
#endif
#ifndef sc_NumStereoViews
#define sc_NumStereoViews 1
#endif
#ifndef sc_OITMaxLayers4Plus1
#define sc_OITMaxLayers4Plus1 0
#elif sc_OITMaxLayers4Plus1==1
#undef sc_OITMaxLayers4Plus1
#define sc_OITMaxLayers4Plus1 1
#endif
#ifndef sc_OITMaxLayersVisualizeLayerCount
#define sc_OITMaxLayersVisualizeLayerCount 0
#elif sc_OITMaxLayersVisualizeLayerCount==1
#undef sc_OITMaxLayersVisualizeLayerCount
#define sc_OITMaxLayersVisualizeLayerCount 1
#endif
#ifndef sc_OITMaxLayers8
#define sc_OITMaxLayers8 0
#elif sc_OITMaxLayers8==1
#undef sc_OITMaxLayers8
#define sc_OITMaxLayers8 1
#endif
#ifndef sc_OITFrontLayerPass
#define sc_OITFrontLayerPass 0
#elif sc_OITFrontLayerPass==1
#undef sc_OITFrontLayerPass
#define sc_OITFrontLayerPass 1
#endif
#ifndef sc_OITDepthPrepass
#define sc_OITDepthPrepass 0
#elif sc_OITDepthPrepass==1
#undef sc_OITDepthPrepass
#define sc_OITDepthPrepass 1
#endif
#ifndef ENABLE_STIPPLE_PATTERN_TEST
#define ENABLE_STIPPLE_PATTERN_TEST 0
#elif ENABLE_STIPPLE_PATTERN_TEST==1
#undef ENABLE_STIPPLE_PATTERN_TEST
#define ENABLE_STIPPLE_PATTERN_TEST 1
#endif
#ifndef sc_ProjectiveShadowsCaster
#define sc_ProjectiveShadowsCaster 0
#elif sc_ProjectiveShadowsCaster==1
#undef sc_ProjectiveShadowsCaster
#define sc_ProjectiveShadowsCaster 1
#endif
#ifndef sc_RenderAlphaToColor
#define sc_RenderAlphaToColor 0
#elif sc_RenderAlphaToColor==1
#undef sc_RenderAlphaToColor
#define sc_RenderAlphaToColor 1
#endif
#ifndef sc_BlendMode_Custom
#define sc_BlendMode_Custom 0
#elif sc_BlendMode_Custom==1
#undef sc_BlendMode_Custom
#define sc_BlendMode_Custom 1
#endif
#ifndef sc_Voxelization
#define sc_Voxelization 0
#elif sc_Voxelization==1
#undef sc_Voxelization
#define sc_Voxelization 1
#endif
#ifndef sc_OutputBounds
#define sc_OutputBounds 0
#elif sc_OutputBounds==1
#undef sc_OutputBounds
#define sc_OutputBounds 1
#endif
#ifndef audioTexHasSwappedViews
#define audioTexHasSwappedViews 0
#elif audioTexHasSwappedViews==1
#undef audioTexHasSwappedViews
#define audioTexHasSwappedViews 1
#endif
#ifndef gradientTexHasSwappedViews
#define gradientTexHasSwappedViews 0
#elif gradientTexHasSwappedViews==1
#undef gradientTexHasSwappedViews
#define gradientTexHasSwappedViews 1
#endif
#ifndef NODE_27_DROPLIST_ITEM
#define NODE_27_DROPLIST_ITEM 0
#endif
#ifndef audioTexLayout
#define audioTexLayout 0
#endif
#ifndef SC_USE_UV_TRANSFORM_audioTex
#define SC_USE_UV_TRANSFORM_audioTex 0
#elif SC_USE_UV_TRANSFORM_audioTex==1
#undef SC_USE_UV_TRANSFORM_audioTex
#define SC_USE_UV_TRANSFORM_audioTex 1
#endif
#ifndef SC_SOFTWARE_WRAP_MODE_U_audioTex
#define SC_SOFTWARE_WRAP_MODE_U_audioTex -1
#endif
#ifndef SC_SOFTWARE_WRAP_MODE_V_audioTex
#define SC_SOFTWARE_WRAP_MODE_V_audioTex -1
#endif
#ifndef SC_USE_UV_MIN_MAX_audioTex
#define SC_USE_UV_MIN_MAX_audioTex 0
#elif SC_USE_UV_MIN_MAX_audioTex==1
#undef SC_USE_UV_MIN_MAX_audioTex
#define SC_USE_UV_MIN_MAX_audioTex 1
#endif
#ifndef SC_USE_CLAMP_TO_BORDER_audioTex
#define SC_USE_CLAMP_TO_BORDER_audioTex 0
#elif SC_USE_CLAMP_TO_BORDER_audioTex==1
#undef SC_USE_CLAMP_TO_BORDER_audioTex
#define SC_USE_CLAMP_TO_BORDER_audioTex 1
#endif
#ifndef gradientTexLayout
#define gradientTexLayout 0
#endif
#ifndef SC_USE_UV_TRANSFORM_gradientTex
#define SC_USE_UV_TRANSFORM_gradientTex 0
#elif SC_USE_UV_TRANSFORM_gradientTex==1
#undef SC_USE_UV_TRANSFORM_gradientTex
#define SC_USE_UV_TRANSFORM_gradientTex 1
#endif
#ifndef SC_SOFTWARE_WRAP_MODE_U_gradientTex
#define SC_SOFTWARE_WRAP_MODE_U_gradientTex -1
#endif
#ifndef SC_SOFTWARE_WRAP_MODE_V_gradientTex
#define SC_SOFTWARE_WRAP_MODE_V_gradientTex -1
#endif
#ifndef SC_USE_UV_MIN_MAX_gradientTex
#define SC_USE_UV_MIN_MAX_gradientTex 0
#elif SC_USE_UV_MIN_MAX_gradientTex==1
#undef SC_USE_UV_MIN_MAX_gradientTex
#define SC_USE_UV_MIN_MAX_gradientTex 1
#endif
#ifndef SC_USE_CLAMP_TO_BORDER_gradientTex
#define SC_USE_CLAMP_TO_BORDER_gradientTex 0
#elif SC_USE_CLAMP_TO_BORDER_gradientTex==1
#undef SC_USE_CLAMP_TO_BORDER_gradientTex
#define SC_USE_CLAMP_TO_BORDER_gradientTex 1
#endif
#ifndef sc_DepthOnly
#define sc_DepthOnly 0
#elif sc_DepthOnly==1
#undef sc_DepthOnly
#define sc_DepthOnly 1
#endif
uniform vec4 sc_CurrentRenderTargetDims;
uniform float sc_ShadowDensity;
uniform vec4 sc_ShadowColor;
uniform vec4 sc_UniformConstants;
uniform float correctedIntensity;
uniform mat3 intensityTextureTransform;
uniform vec4 intensityTextureUvMinMax;
uniform vec4 intensityTextureBorderColor;
uniform mat4 sc_ProjectionMatrixArray[sc_NumStereoViews];
uniform float alphaTestThreshold;
uniform vec4 baseColor;
uniform vec4 endColor;
uniform vec4 startColor;
uniform float Port_Value2_N005;
uniform mat3 audioTexTransform;
uniform vec4 audioTexUvMinMax;
uniform vec4 audioTexBorderColor;
uniform float Port_Value2_N021;
uniform float Port_Value3_N021;
uniform float Port_Value4_N021;
uniform mat3 gradientTexTransform;
uniform vec4 gradientTexUvMinMax;
uniform vec4 gradientTexBorderColor;
uniform int PreviewEnabled;
uniform sampler2D audioTex;
uniform sampler2DArray audioTexArrSC;
uniform sampler2D gradientTex;
uniform sampler2DArray gradientTexArrSC;
uniform sampler2D sc_ScreenTexture;
uniform sampler2DArray sc_ScreenTextureArrSC;
uniform sampler2D intensityTexture;
uniform sampler2DArray intensityTextureArrSC;
uniform sampler2D sc_OITFrontDepthTexture;
uniform sampler2D sc_OITDepthHigh0;
uniform sampler2D sc_OITDepthLow0;
uniform sampler2D sc_OITAlpha0;
uniform sampler2D sc_OITDepthHigh1;
uniform sampler2D sc_OITDepthLow1;
uniform sampler2D sc_OITAlpha1;
uniform sampler2D sc_OITFilteredDepthBoundsTexture;
flat in int varStereoViewID;
in vec4 varPosAndMotion;
in vec4 varNormalAndMotion;
in float varClipDistance;
#if sc_FramebufferFetch&&defined(GL_EXT_shader_framebuffer_fetch)
#define out inout
#endif
layout(location=0) out vec4 sc_FragData0;
#if sc_FramebufferFetch&&defined(GL_EXT_shader_framebuffer_fetch)
#undef out
#endif
in vec4 varScreenPos;
in float varViewSpaceDepth;
in vec4 PreviewVertexColor;
in float PreviewVertexSaved;
in float Interpolator_gInstanceRatio;
in vec4 varTangent;
in vec4 varTex01;
in vec2 varScreenTexturePos;
in vec2 varShadowTex;
in vec4 varColor;
int sc_GetStereoViewIndex()
{
int l9_0;
#if (sc_StereoRenderingMode==0)
{
l9_0=0;
}
#else
{
l9_0=varStereoViewID;
}
#endif
return l9_0;
}
int audioTexGetStereoViewIndex()
{
int l9_0;
#if (audioTexHasSwappedViews)
{
l9_0=1-sc_GetStereoViewIndex();
}
#else
{
l9_0=sc_GetStereoViewIndex();
}
#endif
return l9_0;
}
void sc_SoftwareWrapEarly(inout float uv,int softwareWrapMode)
{
if (softwareWrapMode==1)
{
uv=fract(uv);
}
else
{
if (softwareWrapMode==2)
{
float l9_0=fract(uv);
uv=mix(l9_0,1.0-l9_0,clamp(step(0.25,fract((uv-l9_0)*0.5)),0.0,1.0));
}
}
}
void sc_ClampUV(inout float value,float minValue,float maxValue,bool useClampToBorder,inout float clampToBorderFactor)
{
float l9_0=clamp(value,minValue,maxValue);
float l9_1=step(abs(value-l9_0),9.9999997e-06);
clampToBorderFactor*=(l9_1+((1.0-float(useClampToBorder))*(1.0-l9_1)));
value=l9_0;
}
vec2 sc_TransformUV(vec2 uv,bool useUvTransform,mat3 uvTransform)
{
if (useUvTransform)
{
uv=vec2((uvTransform*vec3(uv,1.0)).xy);
}
return uv;
}
void sc_SoftwareWrapLate(inout float uv,int softwareWrapMode,bool useClampToBorder,inout float clampToBorderFactor)
{
if ((softwareWrapMode==0)||(softwareWrapMode==3))
{
sc_ClampUV(uv,0.0,1.0,useClampToBorder,clampToBorderFactor);
}
}
vec3 sc_SamplingCoordsViewToGlobal(vec2 uv,int renderingLayout,int viewIndex)
{
vec3 l9_0;
if (renderingLayout==0)
{
l9_0=vec3(uv,0.0);
}
else
{
vec3 l9_1;
if (renderingLayout==1)
{
l9_1=vec3(uv.x,(uv.y*0.5)+(0.5-(float(viewIndex)*0.5)),0.0);
}
else
{
l9_1=vec3(uv,float(viewIndex));
}
l9_0=l9_1;
}
return l9_0;
}
int gradientTexGetStereoViewIndex()
{
int l9_0;
#if (gradientTexHasSwappedViews)
{
l9_0=1-sc_GetStereoViewIndex();
}
#else
{
l9_0=sc_GetStereoViewIndex();
}
#endif
return l9_0;
}
vec2 sc_SamplingCoordsGlobalToView(vec3 uvi,int renderingLayout,int viewIndex)
{
if (renderingLayout==1)
{
uvi.y=((2.0*uvi.y)+float(viewIndex))-1.0;
}
return uvi.xy;
}
vec2 sc_ScreenCoordsGlobalToView(vec2 uv)
{
vec2 l9_0;
#if (sc_StereoRenderingMode==1)
{
l9_0=sc_SamplingCoordsGlobalToView(vec3(uv,0.0),1,sc_GetStereoViewIndex());
}
#else
{
l9_0=uv;
}
#endif
return l9_0;
}
int sc_ScreenTextureGetStereoViewIndex()
{
int l9_0;
#if (sc_ScreenTextureHasSwappedViews)
{
l9_0=1-sc_GetStereoViewIndex();
}
#else
{
l9_0=sc_GetStereoViewIndex();
}
#endif
return l9_0;
}
vec4 sc_readFragData0()
{
#if sc_FramebufferFetch
#ifdef GL_EXT_shader_framebuffer_fetch
return sc_FragData0;
#elif defined(GL_ARM_shader_framebuffer_fetch)
return gl_LastFragColorARM;
#endif
#else
return vec4(0.0);
#endif
}
int intensityTextureGetStereoViewIndex()
{
int l9_0;
#if (intensityTextureHasSwappedViews)
{
l9_0=1-sc_GetStereoViewIndex();
}
#else
{
l9_0=sc_GetStereoViewIndex();
}
#endif
return l9_0;
}
float transformSingleColor(float original,float intMap,float target)
{
#if ((BLEND_MODE_REALISTIC||BLEND_MODE_FORGRAY)||BLEND_MODE_NOTBRIGHT)
{
return original/pow(1.0-target,intMap);
}
#else
{
#if (BLEND_MODE_DIVISION)
{
return original/(1.0-target);
}
#else
{
#if (BLEND_MODE_BRIGHT)
{
return original/pow(1.0-target,2.0-(2.0*original));
}
#endif
}
#endif
}
#endif
return 0.0;
}
vec3 RGBtoHCV(vec3 rgb)
{
vec4 l9_0;
if (rgb.y<rgb.z)
{
l9_0=vec4(rgb.zy,-1.0,0.66666669);
}
else
{
l9_0=vec4(rgb.yz,0.0,-0.33333334);
}
vec4 l9_1;
if (rgb.x<l9_0.x)
{
l9_1=vec4(l9_0.xyw,rgb.x);
}
else
{
l9_1=vec4(rgb.x,l9_0.yzx);
}
float l9_2=l9_1.x-min(l9_1.w,l9_1.y);
return vec3(abs(((l9_1.w-l9_1.y)/((6.0*l9_2)+1e-07))+l9_1.z),l9_2,l9_1.x);
}
vec3 RGBToHSL(vec3 rgb)
{
vec3 l9_0=RGBtoHCV(rgb);
float l9_1=l9_0.y;
float l9_2=l9_0.z-(l9_1*0.5);
return vec3(l9_0.x,l9_1/((1.0-abs((2.0*l9_2)-1.0))+1e-07),l9_2);
}
vec3 HUEtoRGB(float hue)
{
return clamp(vec3(abs((6.0*hue)-3.0)-1.0,2.0-abs((6.0*hue)-2.0),2.0-abs((6.0*hue)-4.0)),vec3(0.0),vec3(1.0));
}
vec3 HSLToRGB(vec3 hsl)
{
return ((HUEtoRGB(hsl.x)-vec3(0.5))*((1.0-abs((2.0*hsl.z)-1.0))*hsl.y))+vec3(hsl.z);
}
vec3 transformColor(float yValue,vec3 original,vec3 target,float weight,float intMap)
{
#if (BLEND_MODE_INTENSE)
{
return mix(original,HSLToRGB(vec3(target.x,target.y,RGBToHSL(original).z)),vec3(weight));
}
#else
{
return mix(original,clamp(vec3(transformSingleColor(yValue,intMap,target.x),transformSingleColor(yValue,intMap,target.y),transformSingleColor(yValue,intMap,target.z)),vec3(0.0),vec3(1.0)),vec3(weight));
}
#endif
}
vec3 definedBlend(vec3 a,vec3 b)
{
#if (BLEND_MODE_LIGHTEN)
{
return max(a,b);
}
#else
{
#if (BLEND_MODE_DARKEN)
{
return min(a,b);
}
#else
{
#if (BLEND_MODE_DIVIDE)
{
return b/a;
}
#else
{
#if (BLEND_MODE_AVERAGE)
{
return (a+b)*0.5;
}
#else
{
#if (BLEND_MODE_SUBTRACT)
{
return max((a+b)-vec3(1.0),vec3(0.0));
}
#else
{
#if (BLEND_MODE_DIFFERENCE)
{
return abs(a-b);
}
#else
{
#if (BLEND_MODE_NEGATION)
{
return vec3(1.0)-abs((vec3(1.0)-a)-b);
}
#else
{
#if (BLEND_MODE_EXCLUSION)
{
return (a+b)-((a*2.0)*b);
}
#else
{
#if (BLEND_MODE_OVERLAY)
{
float l9_0;
if (a.x<0.5)
{
l9_0=(2.0*a.x)*b.x;
}
else
{
l9_0=1.0-((2.0*(1.0-a.x))*(1.0-b.x));
}
float l9_1;
if (a.y<0.5)
{
l9_1=(2.0*a.y)*b.y;
}
else
{
l9_1=1.0-((2.0*(1.0-a.y))*(1.0-b.y));
}
float l9_2;
if (a.z<0.5)
{
l9_2=(2.0*a.z)*b.z;
}
else
{
l9_2=1.0-((2.0*(1.0-a.z))*(1.0-b.z));
}
return vec3(l9_0,l9_1,l9_2);
}
#else
{
#if (BLEND_MODE_SOFT_LIGHT)
{
return (((vec3(1.0)-(b*2.0))*a)*a)+((a*2.0)*b);
}
#else
{
#if (BLEND_MODE_HARD_LIGHT)
{
float l9_3;
if (b.x<0.5)
{
l9_3=(2.0*b.x)*a.x;
}
else
{
l9_3=1.0-((2.0*(1.0-b.x))*(1.0-a.x));
}
float l9_4;
if (b.y<0.5)
{
l9_4=(2.0*b.y)*a.y;
}
else
{
l9_4=1.0-((2.0*(1.0-b.y))*(1.0-a.y));
}
float l9_5;
if (b.z<0.5)
{
l9_5=(2.0*b.z)*a.z;
}
else
{
l9_5=1.0-((2.0*(1.0-b.z))*(1.0-a.z));
}
return vec3(l9_3,l9_4,l9_5);
}
#else
{
#if (BLEND_MODE_COLOR_DODGE)
{
float l9_6;
if (b.x==1.0)
{
l9_6=b.x;
}
else
{
l9_6=min(a.x/(1.0-b.x),1.0);
}
float l9_7;
if (b.y==1.0)
{
l9_7=b.y;
}
else
{
l9_7=min(a.y/(1.0-b.y),1.0);
}
float l9_8;
if (b.z==1.0)
{
l9_8=b.z;
}
else
{
l9_8=min(a.z/(1.0-b.z),1.0);
}
return vec3(l9_6,l9_7,l9_8);
}
#else
{
#if (BLEND_MODE_COLOR_BURN)
{
float l9_9;
if (b.x==0.0)
{
l9_9=b.x;
}
else
{
l9_9=max(1.0-((1.0-a.x)/b.x),0.0);
}
float l9_10;
if (b.y==0.0)
{
l9_10=b.y;
}
else
{
l9_10=max(1.0-((1.0-a.y)/b.y),0.0);
}
float l9_11;
if (b.z==0.0)
{
l9_11=b.z;
}
else
{
l9_11=max(1.0-((1.0-a.z)/b.z),0.0);
}
return vec3(l9_9,l9_10,l9_11);
}
#else
{
#if (BLEND_MODE_LINEAR_LIGHT)
{
float l9_12;
if (b.x<0.5)
{
l9_12=max((a.x+(2.0*b.x))-1.0,0.0);
}
else
{
l9_12=min(a.x+(2.0*(b.x-0.5)),1.0);
}
float l9_13;
if (b.y<0.5)
{
l9_13=max((a.y+(2.0*b.y))-1.0,0.0);
}
else
{
l9_13=min(a.y+(2.0*(b.y-0.5)),1.0);
}
float l9_14;
if (b.z<0.5)
{
l9_14=max((a.z+(2.0*b.z))-1.0,0.0);
}
else
{
l9_14=min(a.z+(2.0*(b.z-0.5)),1.0);
}
return vec3(l9_12,l9_13,l9_14);
}
#else
{
#if (BLEND_MODE_VIVID_LIGHT)
{
float l9_15;
if (b.x<0.5)
{
float l9_16;
if ((2.0*b.x)==0.0)
{
l9_16=2.0*b.x;
}
else
{
l9_16=max(1.0-((1.0-a.x)/(2.0*b.x)),0.0);
}
l9_15=l9_16;
}
else
{
float l9_17;
if ((2.0*(b.x-0.5))==1.0)
{
l9_17=2.0*(b.x-0.5);
}
else
{
l9_17=min(a.x/(1.0-(2.0*(b.x-0.5))),1.0);
}
l9_15=l9_17;
}
float l9_18;
if (b.y<0.5)
{
float l9_19;
if ((2.0*b.y)==0.0)
{
l9_19=2.0*b.y;
}
else
{
l9_19=max(1.0-((1.0-a.y)/(2.0*b.y)),0.0);
}
l9_18=l9_19;
}
else
{
float l9_20;
if ((2.0*(b.y-0.5))==1.0)
{
l9_20=2.0*(b.y-0.5);
}
else
{
l9_20=min(a.y/(1.0-(2.0*(b.y-0.5))),1.0);
}
l9_18=l9_20;
}
float l9_21;
if (b.z<0.5)
{
float l9_22;
if ((2.0*b.z)==0.0)
{
l9_22=2.0*b.z;
}
else
{
l9_22=max(1.0-((1.0-a.z)/(2.0*b.z)),0.0);
}
l9_21=l9_22;
}
else
{
float l9_23;
if ((2.0*(b.z-0.5))==1.0)
{
l9_23=2.0*(b.z-0.5);
}
else
{
l9_23=min(a.z/(1.0-(2.0*(b.z-0.5))),1.0);
}
l9_21=l9_23;
}
return vec3(l9_15,l9_18,l9_21);
}
#else
{
#if (BLEND_MODE_PIN_LIGHT)
{
float l9_24;
if (b.x<0.5)
{
l9_24=min(a.x,2.0*b.x);
}
else
{
l9_24=max(a.x,2.0*(b.x-0.5));
}
float l9_25;
if (b.y<0.5)
{
l9_25=min(a.y,2.0*b.y);
}
else
{
l9_25=max(a.y,2.0*(b.y-0.5));
}
float l9_26;
if (b.z<0.5)
{
l9_26=min(a.z,2.0*b.z);
}
else
{
l9_26=max(a.z,2.0*(b.z-0.5));
}
return vec3(l9_24,l9_25,l9_26);
}
#else
{
#if (BLEND_MODE_HARD_MIX)
{
float l9_27;
if (b.x<0.5)
{
float l9_28;
if ((2.0*b.x)==0.0)
{
l9_28=2.0*b.x;
}
else
{
l9_28=max(1.0-((1.0-a.x)/(2.0*b.x)),0.0);
}
l9_27=l9_28;
}
else
{
float l9_29;
if ((2.0*(b.x-0.5))==1.0)
{
l9_29=2.0*(b.x-0.5);
}
else
{
l9_29=min(a.x/(1.0-(2.0*(b.x-0.5))),1.0);
}
l9_27=l9_29;
}
bool l9_30=l9_27<0.5;
float l9_31;
if (b.y<0.5)
{
float l9_32;
if ((2.0*b.y)==0.0)
{
l9_32=2.0*b.y;
}
else
{
l9_32=max(1.0-((1.0-a.y)/(2.0*b.y)),0.0);
}
l9_31=l9_32;
}
else
{
float l9_33;
if ((2.0*(b.y-0.5))==1.0)
{
l9_33=2.0*(b.y-0.5);
}
else
{
l9_33=min(a.y/(1.0-(2.0*(b.y-0.5))),1.0);
}
l9_31=l9_33;
}
bool l9_34=l9_31<0.5;
float l9_35;
if (b.z<0.5)
{
float l9_36;
if ((2.0*b.z)==0.0)
{
l9_36=2.0*b.z;
}
else
{
l9_36=max(1.0-((1.0-a.z)/(2.0*b.z)),0.0);
}
l9_35=l9_36;
}
else
{
float l9_37;
if ((2.0*(b.z-0.5))==1.0)
{
l9_37=2.0*(b.z-0.5);
}
else
{
l9_37=min(a.z/(1.0-(2.0*(b.z-0.5))),1.0);
}
l9_35=l9_37;
}
return vec3(l9_30 ? 0.0 : 1.0,l9_34 ? 0.0 : 1.0,(l9_35<0.5) ? 0.0 : 1.0);
}
#else
{
#if (BLEND_MODE_HARD_REFLECT)
{
float l9_38;
if (b.x==1.0)
{
l9_38=b.x;
}
else
{
l9_38=min((a.x*a.x)/(1.0-b.x),1.0);
}
float l9_39;
if (b.y==1.0)
{
l9_39=b.y;
}
else
{
l9_39=min((a.y*a.y)/(1.0-b.y),1.0);
}
float l9_40;
if (b.z==1.0)
{
l9_40=b.z;
}
else
{
l9_40=min((a.z*a.z)/(1.0-b.z),1.0);
}
return vec3(l9_38,l9_39,l9_40);
}
#else
{
#if (BLEND_MODE_HARD_GLOW)
{
float l9_41;
if (a.x==1.0)
{
l9_41=a.x;
}
else
{
l9_41=min((b.x*b.x)/(1.0-a.x),1.0);
}
float l9_42;
if (a.y==1.0)
{
l9_42=a.y;
}
else
{
l9_42=min((b.y*b.y)/(1.0-a.y),1.0);
}
float l9_43;
if (a.z==1.0)
{
l9_43=a.z;
}
else
{
l9_43=min((b.z*b.z)/(1.0-a.z),1.0);
}
return vec3(l9_41,l9_42,l9_43);
}
#else
{
#if (BLEND_MODE_HARD_PHOENIX)
{
return (min(a,b)-max(a,b))+vec3(1.0);
}
#else
{
#if (BLEND_MODE_HUE)
{
return HSLToRGB(vec3(RGBToHSL(b).x,RGBToHSL(a).yz));
}
#else
{
#if (BLEND_MODE_SATURATION)
{
vec3 l9_44=RGBToHSL(a);
return HSLToRGB(vec3(l9_44.x,RGBToHSL(b).y,l9_44.z));
}
#else
{
#if (BLEND_MODE_COLOR)
{
return HSLToRGB(vec3(RGBToHSL(b).xy,RGBToHSL(a).z));
}
#else
{
#if (BLEND_MODE_LUMINOSITY)
{
return HSLToRGB(vec3(RGBToHSL(a).xy,RGBToHSL(b).z));
}
#else
{
vec3 l9_45=a;
vec3 l9_46=b;
float l9_47=((0.29899999*l9_45.x)+(0.58700001*l9_45.y))+(0.114*l9_45.z);
float l9_48=pow(l9_47,1.0/correctedIntensity);
vec4 l9_49;
#if (intensityTextureLayout==2)
{
bool l9_50=(int(SC_USE_CLAMP_TO_BORDER_intensityTexture)!=0)&&(!(int(SC_USE_UV_MIN_MAX_intensityTexture)!=0));
float l9_51=l9_48;
sc_SoftwareWrapEarly(l9_51,ivec2(SC_SOFTWARE_WRAP_MODE_U_intensityTexture,SC_SOFTWARE_WRAP_MODE_V_intensityTexture).x);
float l9_52=l9_51;
float l9_53=0.5;
sc_SoftwareWrapEarly(l9_53,ivec2(SC_SOFTWARE_WRAP_MODE_U_intensityTexture,SC_SOFTWARE_WRAP_MODE_V_intensityTexture).y);
float l9_54=l9_53;
vec2 l9_55;
float l9_56;
#if (SC_USE_UV_MIN_MAX_intensityTexture)
{
bool l9_57;
#if (SC_USE_CLAMP_TO_BORDER_intensityTexture)
{
l9_57=ivec2(SC_SOFTWARE_WRAP_MODE_U_intensityTexture,SC_SOFTWARE_WRAP_MODE_V_intensityTexture).x==3;
}
#else
{
l9_57=(int(SC_USE_CLAMP_TO_BORDER_intensityTexture)!=0);
}
#endif
float l9_58=l9_52;
float l9_59=1.0;
sc_ClampUV(l9_58,intensityTextureUvMinMax.x,intensityTextureUvMinMax.z,l9_57,l9_59);
float l9_60=l9_58;
float l9_61=l9_59;
bool l9_62;
#if (SC_USE_CLAMP_TO_BORDER_intensityTexture)
{
l9_62=ivec2(SC_SOFTWARE_WRAP_MODE_U_intensityTexture,SC_SOFTWARE_WRAP_MODE_V_intensityTexture).y==3;
}
#else
{
l9_62=(int(SC_USE_CLAMP_TO_BORDER_intensityTexture)!=0);
}
#endif
float l9_63=l9_54;
float l9_64=l9_61;
sc_ClampUV(l9_63,intensityTextureUvMinMax.y,intensityTextureUvMinMax.w,l9_62,l9_64);
l9_56=l9_64;
l9_55=vec2(l9_60,l9_63);
}
#else
{
l9_56=1.0;
l9_55=vec2(l9_52,l9_54);
}
#endif
vec2 l9_65=sc_TransformUV(l9_55,(int(SC_USE_UV_TRANSFORM_intensityTexture)!=0),intensityTextureTransform);
float l9_66=l9_65.x;
float l9_67=l9_56;
sc_SoftwareWrapLate(l9_66,ivec2(SC_SOFTWARE_WRAP_MODE_U_intensityTexture,SC_SOFTWARE_WRAP_MODE_V_intensityTexture).x,l9_50,l9_67);
float l9_68=l9_65.y;
float l9_69=l9_67;
sc_SoftwareWrapLate(l9_68,ivec2(SC_SOFTWARE_WRAP_MODE_U_intensityTexture,SC_SOFTWARE_WRAP_MODE_V_intensityTexture).y,l9_50,l9_69);
float l9_70=l9_69;
vec3 l9_71=sc_SamplingCoordsViewToGlobal(vec2(l9_66,l9_68),intensityTextureLayout,intensityTextureGetStereoViewIndex());
vec4 l9_72=texture(intensityTextureArrSC,l9_71,0.0);
vec4 l9_73;
#if (SC_USE_CLAMP_TO_BORDER_intensityTexture)
{
l9_73=mix(intensityTextureBorderColor,l9_72,vec4(l9_70));
}
#else
{
l9_73=l9_72;
}
#endif
l9_49=l9_73;
}
#else
{
bool l9_74=(int(SC_USE_CLAMP_TO_BORDER_intensityTexture)!=0)&&(!(int(SC_USE_UV_MIN_MAX_intensityTexture)!=0));
float l9_75=l9_48;
sc_SoftwareWrapEarly(l9_75,ivec2(SC_SOFTWARE_WRAP_MODE_U_intensityTexture,SC_SOFTWARE_WRAP_MODE_V_intensityTexture).x);
float l9_76=l9_75;
float l9_77=0.5;
sc_SoftwareWrapEarly(l9_77,ivec2(SC_SOFTWARE_WRAP_MODE_U_intensityTexture,SC_SOFTWARE_WRAP_MODE_V_intensityTexture).y);
float l9_78=l9_77;
vec2 l9_79;
float l9_80;
#if (SC_USE_UV_MIN_MAX_intensityTexture)
{
bool l9_81;
#if (SC_USE_CLAMP_TO_BORDER_intensityTexture)
{
l9_81=ivec2(SC_SOFTWARE_WRAP_MODE_U_intensityTexture,SC_SOFTWARE_WRAP_MODE_V_intensityTexture).x==3;
}
#else
{
l9_81=(int(SC_USE_CLAMP_TO_BORDER_intensityTexture)!=0);
}
#endif
float l9_82=l9_76;
float l9_83=1.0;
sc_ClampUV(l9_82,intensityTextureUvMinMax.x,intensityTextureUvMinMax.z,l9_81,l9_83);
float l9_84=l9_82;
float l9_85=l9_83;
bool l9_86;
#if (SC_USE_CLAMP_TO_BORDER_intensityTexture)
{
l9_86=ivec2(SC_SOFTWARE_WRAP_MODE_U_intensityTexture,SC_SOFTWARE_WRAP_MODE_V_intensityTexture).y==3;
}
#else
{
l9_86=(int(SC_USE_CLAMP_TO_BORDER_intensityTexture)!=0);
}
#endif
float l9_87=l9_78;
float l9_88=l9_85;
sc_ClampUV(l9_87,intensityTextureUvMinMax.y,intensityTextureUvMinMax.w,l9_86,l9_88);
l9_80=l9_88;
l9_79=vec2(l9_84,l9_87);
}
#else
{
l9_80=1.0;
l9_79=vec2(l9_76,l9_78);
}
#endif
vec2 l9_89=sc_TransformUV(l9_79,(int(SC_USE_UV_TRANSFORM_intensityTexture)!=0),intensityTextureTransform);
float l9_90=l9_89.x;
float l9_91=l9_80;
sc_SoftwareWrapLate(l9_90,ivec2(SC_SOFTWARE_WRAP_MODE_U_intensityTexture,SC_SOFTWARE_WRAP_MODE_V_intensityTexture).x,l9_74,l9_91);
float l9_92=l9_89.y;
float l9_93=l9_91;
sc_SoftwareWrapLate(l9_92,ivec2(SC_SOFTWARE_WRAP_MODE_U_intensityTexture,SC_SOFTWARE_WRAP_MODE_V_intensityTexture).y,l9_74,l9_93);
float l9_94=l9_93;
vec3 l9_95=sc_SamplingCoordsViewToGlobal(vec2(l9_90,l9_92),intensityTextureLayout,intensityTextureGetStereoViewIndex());
vec4 l9_96=texture(intensityTexture,l9_95.xy,0.0);
vec4 l9_97;
#if (SC_USE_CLAMP_TO_BORDER_intensityTexture)
{
l9_97=mix(intensityTextureBorderColor,l9_96,vec4(l9_94));
}
#else
{
l9_97=l9_96;
}
#endif
l9_49=l9_97;
}
#endif
float l9_98=((((l9_49.x*256.0)+l9_49.y)+(l9_49.z/256.0))/257.00391)*16.0;
float l9_99;
#if (BLEND_MODE_FORGRAY)
{
l9_99=max(l9_98,1.0);
}
#else
{
l9_99=l9_98;
}
#endif
float l9_100;
#if (BLEND_MODE_NOTBRIGHT)
{
l9_100=min(l9_99,1.0);
}
#else
{
l9_100=l9_99;
}
#endif
return transformColor(l9_47,l9_45,l9_46,1.0,l9_100);
}
#endif
}
#endif
}
#endif
}
#endif
}
#endif
}
#endif
}
#endif
}
#endif
}
#endif
}
#endif
}
#endif
}
#endif
}
#endif
}
#endif
}
#endif
}
#endif
}
#endif
}
#endif
}
#endif
}
#endif
}
#endif
}
#endif
}
#endif
}
#endif
}
vec4 sc_OutputMotionVectorIfNeeded(vec4 finalColor)
{
#if (sc_MotionVectorsPass)
{
float l9_0=floor(((varPosAndMotion.w*5.0)+0.5)*65535.0);
float l9_1=floor(l9_0*0.00390625);
float l9_2=floor(((varNormalAndMotion.w*5.0)+0.5)*65535.0);
float l9_3=floor(l9_2*0.00390625);
return vec4(l9_1/255.0,(l9_0-(l9_1*256.0))/255.0,l9_3/255.0,(l9_2-(l9_3*256.0))/255.0);
}
#else
{
return finalColor;
}
#endif
}
void sc_writeFragData0(vec4 col)
{
#if (sc_ShaderCacheConstant!=0)
{
col.x+=(sc_UniformConstants.x*float(sc_ShaderCacheConstant));
}
#endif
sc_FragData0=col;
}
float getFrontLayerZTestEpsilon()
{
#if (sc_SkinBonesCount>0)
{
return 5e-07;
}
#else
{
return 5.0000001e-08;
}
#endif
}
void unpackValues(float channel,int passIndex,inout int values[8])
{
#if (sc_OITCompositingPass)
{
channel=floor((channel*255.0)+0.5);
int l9_0=((passIndex+1)*4)-1;
for (int snapLoopIndex=0; snapLoopIndex==0; snapLoopIndex+=0)
{
if (l9_0>=(passIndex*4))
{
values[l9_0]=(values[l9_0]*4)+int(floor(mod(channel,4.0)));
channel=floor(channel/4.0);
l9_0--;
continue;
}
else
{
break;
}
}
}
#endif
}
float getDepthOrderingEpsilon()
{
#if (sc_SkinBonesCount>0)
{
return 0.001;
}
#else
{
return 0.0;
}
#endif
}
int encodeDepth(float depth,vec2 depthBounds)
{
float l9_0=(1.0-depthBounds.x)*1000.0;
return int(clamp((depth-l9_0)/((depthBounds.y*1000.0)-l9_0),0.0,1.0)*65535.0);
}
float viewSpaceDepth()
{
#if (UseViewSpaceDepthVariant&&((sc_OITDepthGatherPass||sc_OITCompositingPass)||sc_OITDepthBoundsPass))
{
return varViewSpaceDepth;
}
#else
{
return sc_ProjectionMatrixArray[sc_GetStereoViewIndex()][3].z/(sc_ProjectionMatrixArray[sc_GetStereoViewIndex()][2].z+((gl_FragCoord.z*2.0)-1.0));
}
#endif
}
float packValue(inout int value)
{
#if (sc_OITDepthGatherPass)
{
int l9_0=value;
value/=4;
return floor(floor(mod(float(l9_0),4.0))*64.0)/255.0;
}
#else
{
return 0.0;
}
#endif
}
void main()
{
#if (sc_DepthOnly)
{
return;
}
#endif
#if ((sc_StereoRenderingMode==1)&&(sc_StereoRendering_IsClipDistanceEnabled==0))
{
if (varClipDistance<0.0)
{
discard;
}
}
#endif
vec4 l9_0;
#if (NODE_27_DROPLIST_ITEM==0)
{
l9_0=baseColor;
}
#else
{
vec4 l9_1;
#if (NODE_27_DROPLIST_ITEM==1)
{
vec4 l9_2;
#if (audioTexLayout==2)
{
bool l9_3=(int(SC_USE_CLAMP_TO_BORDER_audioTex)!=0)&&(!(int(SC_USE_UV_MIN_MAX_audioTex)!=0));
float l9_4=Interpolator_gInstanceRatio;
sc_SoftwareWrapEarly(l9_4,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).x);
float l9_5=l9_4;
float l9_6=Port_Value2_N005;
sc_SoftwareWrapEarly(l9_6,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).y);
float l9_7=l9_6;
vec2 l9_8;
float l9_9;
#if (SC_USE_UV_MIN_MAX_audioTex)
{
bool l9_10;
#if (SC_USE_CLAMP_TO_BORDER_audioTex)
{
l9_10=ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).x==3;
}
#else
{
l9_10=(int(SC_USE_CLAMP_TO_BORDER_audioTex)!=0);
}
#endif
float l9_11=l9_5;
float l9_12=1.0;
sc_ClampUV(l9_11,audioTexUvMinMax.x,audioTexUvMinMax.z,l9_10,l9_12);
float l9_13=l9_11;
float l9_14=l9_12;
bool l9_15;
#if (SC_USE_CLAMP_TO_BORDER_audioTex)
{
l9_15=ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).y==3;
}
#else
{
l9_15=(int(SC_USE_CLAMP_TO_BORDER_audioTex)!=0);
}
#endif
float l9_16=l9_7;
float l9_17=l9_14;
sc_ClampUV(l9_16,audioTexUvMinMax.y,audioTexUvMinMax.w,l9_15,l9_17);
l9_9=l9_17;
l9_8=vec2(l9_13,l9_16);
}
#else
{
l9_9=1.0;
l9_8=vec2(l9_5,l9_7);
}
#endif
vec2 l9_18=sc_TransformUV(l9_8,(int(SC_USE_UV_TRANSFORM_audioTex)!=0),audioTexTransform);
float l9_19=l9_18.x;
float l9_20=l9_9;
sc_SoftwareWrapLate(l9_19,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).x,l9_3,l9_20);
float l9_21=l9_18.y;
float l9_22=l9_20;
sc_SoftwareWrapLate(l9_21,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).y,l9_3,l9_22);
float l9_23=l9_22;
vec3 l9_24=sc_SamplingCoordsViewToGlobal(vec2(l9_19,l9_21),audioTexLayout,audioTexGetStereoViewIndex());
vec4 l9_25=texture(audioTexArrSC,l9_24,0.0);
vec4 l9_26;
#if (SC_USE_CLAMP_TO_BORDER_audioTex)
{
l9_26=mix(audioTexBorderColor,l9_25,vec4(l9_23));
}
#else
{
l9_26=l9_25;
}
#endif
l9_2=l9_26;
}
#else
{
bool l9_27=(int(SC_USE_CLAMP_TO_BORDER_audioTex)!=0)&&(!(int(SC_USE_UV_MIN_MAX_audioTex)!=0));
float l9_28=Interpolator_gInstanceRatio;
sc_SoftwareWrapEarly(l9_28,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).x);
float l9_29=l9_28;
float l9_30=Port_Value2_N005;
sc_SoftwareWrapEarly(l9_30,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).y);
float l9_31=l9_30;
vec2 l9_32;
float l9_33;
#if (SC_USE_UV_MIN_MAX_audioTex)
{
bool l9_34;
#if (SC_USE_CLAMP_TO_BORDER_audioTex)
{
l9_34=ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).x==3;
}
#else
{
l9_34=(int(SC_USE_CLAMP_TO_BORDER_audioTex)!=0);
}
#endif
float l9_35=l9_29;
float l9_36=1.0;
sc_ClampUV(l9_35,audioTexUvMinMax.x,audioTexUvMinMax.z,l9_34,l9_36);
float l9_37=l9_35;
float l9_38=l9_36;
bool l9_39;
#if (SC_USE_CLAMP_TO_BORDER_audioTex)
{
l9_39=ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).y==3;
}
#else
{
l9_39=(int(SC_USE_CLAMP_TO_BORDER_audioTex)!=0);
}
#endif
float l9_40=l9_31;
float l9_41=l9_38;
sc_ClampUV(l9_40,audioTexUvMinMax.y,audioTexUvMinMax.w,l9_39,l9_41);
l9_33=l9_41;
l9_32=vec2(l9_37,l9_40);
}
#else
{
l9_33=1.0;
l9_32=vec2(l9_29,l9_31);
}
#endif
vec2 l9_42=sc_TransformUV(l9_32,(int(SC_USE_UV_TRANSFORM_audioTex)!=0),audioTexTransform);
float l9_43=l9_42.x;
float l9_44=l9_33;
sc_SoftwareWrapLate(l9_43,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).x,l9_27,l9_44);
float l9_45=l9_42.y;
float l9_46=l9_44;
sc_SoftwareWrapLate(l9_45,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).y,l9_27,l9_46);
float l9_47=l9_46;
vec3 l9_48=sc_SamplingCoordsViewToGlobal(vec2(l9_43,l9_45),audioTexLayout,audioTexGetStereoViewIndex());
vec4 l9_49=texture(audioTex,l9_48.xy,0.0);
vec4 l9_50;
#if (SC_USE_CLAMP_TO_BORDER_audioTex)
{
l9_50=mix(audioTexBorderColor,l9_49,vec4(l9_47));
}
#else
{
l9_50=l9_49;
}
#endif
l9_2=l9_50;
}
#endif
l9_1=mix(endColor,startColor,vec4(l9_2.x));
}
#else
{
vec4 l9_51;
#if (NODE_27_DROPLIST_ITEM==2)
{
vec4 l9_52;
#if (audioTexLayout==2)
{
bool l9_53=(int(SC_USE_CLAMP_TO_BORDER_audioTex)!=0)&&(!(int(SC_USE_UV_MIN_MAX_audioTex)!=0));
float l9_54=Interpolator_gInstanceRatio;
sc_SoftwareWrapEarly(l9_54,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).x);
float l9_55=l9_54;
float l9_56=Port_Value2_N005;
sc_SoftwareWrapEarly(l9_56,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).y);
float l9_57=l9_56;
vec2 l9_58;
float l9_59;
#if (SC_USE_UV_MIN_MAX_audioTex)
{
bool l9_60;
#if (SC_USE_CLAMP_TO_BORDER_audioTex)
{
l9_60=ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).x==3;
}
#else
{
l9_60=(int(SC_USE_CLAMP_TO_BORDER_audioTex)!=0);
}
#endif
float l9_61=l9_55;
float l9_62=1.0;
sc_ClampUV(l9_61,audioTexUvMinMax.x,audioTexUvMinMax.z,l9_60,l9_62);
float l9_63=l9_61;
float l9_64=l9_62;
bool l9_65;
#if (SC_USE_CLAMP_TO_BORDER_audioTex)
{
l9_65=ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).y==3;
}
#else
{
l9_65=(int(SC_USE_CLAMP_TO_BORDER_audioTex)!=0);
}
#endif
float l9_66=l9_57;
float l9_67=l9_64;
sc_ClampUV(l9_66,audioTexUvMinMax.y,audioTexUvMinMax.w,l9_65,l9_67);
l9_59=l9_67;
l9_58=vec2(l9_63,l9_66);
}
#else
{
l9_59=1.0;
l9_58=vec2(l9_55,l9_57);
}
#endif
vec2 l9_68=sc_TransformUV(l9_58,(int(SC_USE_UV_TRANSFORM_audioTex)!=0),audioTexTransform);
float l9_69=l9_68.x;
float l9_70=l9_59;
sc_SoftwareWrapLate(l9_69,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).x,l9_53,l9_70);
float l9_71=l9_68.y;
float l9_72=l9_70;
sc_SoftwareWrapLate(l9_71,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).y,l9_53,l9_72);
float l9_73=l9_72;
vec3 l9_74=sc_SamplingCoordsViewToGlobal(vec2(l9_69,l9_71),audioTexLayout,audioTexGetStereoViewIndex());
vec4 l9_75=texture(audioTexArrSC,l9_74,0.0);
vec4 l9_76;
#if (SC_USE_CLAMP_TO_BORDER_audioTex)
{
l9_76=mix(audioTexBorderColor,l9_75,vec4(l9_73));
}
#else
{
l9_76=l9_75;
}
#endif
l9_52=l9_76;
}
#else
{
bool l9_77=(int(SC_USE_CLAMP_TO_BORDER_audioTex)!=0)&&(!(int(SC_USE_UV_MIN_MAX_audioTex)!=0));
float l9_78=Interpolator_gInstanceRatio;
sc_SoftwareWrapEarly(l9_78,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).x);
float l9_79=l9_78;
float l9_80=Port_Value2_N005;
sc_SoftwareWrapEarly(l9_80,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).y);
float l9_81=l9_80;
vec2 l9_82;
float l9_83;
#if (SC_USE_UV_MIN_MAX_audioTex)
{
bool l9_84;
#if (SC_USE_CLAMP_TO_BORDER_audioTex)
{
l9_84=ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).x==3;
}
#else
{
l9_84=(int(SC_USE_CLAMP_TO_BORDER_audioTex)!=0);
}
#endif
float l9_85=l9_79;
float l9_86=1.0;
sc_ClampUV(l9_85,audioTexUvMinMax.x,audioTexUvMinMax.z,l9_84,l9_86);
float l9_87=l9_85;
float l9_88=l9_86;
bool l9_89;
#if (SC_USE_CLAMP_TO_BORDER_audioTex)
{
l9_89=ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).y==3;
}
#else
{
l9_89=(int(SC_USE_CLAMP_TO_BORDER_audioTex)!=0);
}
#endif
float l9_90=l9_81;
float l9_91=l9_88;
sc_ClampUV(l9_90,audioTexUvMinMax.y,audioTexUvMinMax.w,l9_89,l9_91);
l9_83=l9_91;
l9_82=vec2(l9_87,l9_90);
}
#else
{
l9_83=1.0;
l9_82=vec2(l9_79,l9_81);
}
#endif
vec2 l9_92=sc_TransformUV(l9_82,(int(SC_USE_UV_TRANSFORM_audioTex)!=0),audioTexTransform);
float l9_93=l9_92.x;
float l9_94=l9_83;
sc_SoftwareWrapLate(l9_93,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).x,l9_77,l9_94);
float l9_95=l9_92.y;
float l9_96=l9_94;
sc_SoftwareWrapLate(l9_95,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).y,l9_77,l9_96);
float l9_97=l9_96;
vec3 l9_98=sc_SamplingCoordsViewToGlobal(vec2(l9_93,l9_95),audioTexLayout,audioTexGetStereoViewIndex());
vec4 l9_99=texture(audioTex,l9_98.xy,0.0);
vec4 l9_100;
#if (SC_USE_CLAMP_TO_BORDER_audioTex)
{
l9_100=mix(audioTexBorderColor,l9_99,vec4(l9_97));
}
#else
{
l9_100=l9_99;
}
#endif
l9_52=l9_100;
}
#endif
vec4 l9_101=vec4(l9_52.x,Port_Value2_N021,Port_Value3_N021,Port_Value4_N021);
float l9_102=3.0*fract(l9_52.x+0.16666667);
float l9_103=2.0*fract(l9_102);
vec2 l9_104=l9_101.zz-((vec2(1.0,l9_103)-vec2(max(0.0,l9_103-1.0)))*(Port_Value3_N021*clamp(Port_Value2_N021,0.0,1.0)));
vec3 l9_105=vec3(l9_101.z,l9_104.x,l9_104.y);
vec3 l9_106;
if (l9_102>=1.0)
{
l9_106=l9_105.zxy;
}
else
{
l9_106=l9_105;
}
vec3 l9_107;
if (l9_102>=2.0)
{
l9_107=l9_106.zxy;
}
else
{
l9_107=l9_106;
}
l9_51=vec4(l9_107,Port_Value4_N021);
}
#else
{
vec4 l9_108;
#if (audioTexLayout==2)
{
bool l9_109=(int(SC_USE_CLAMP_TO_BORDER_audioTex)!=0)&&(!(int(SC_USE_UV_MIN_MAX_audioTex)!=0));
float l9_110=Interpolator_gInstanceRatio;
sc_SoftwareWrapEarly(l9_110,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).x);
float l9_111=l9_110;
float l9_112=Port_Value2_N005;
sc_SoftwareWrapEarly(l9_112,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).y);
float l9_113=l9_112;
vec2 l9_114;
float l9_115;
#if (SC_USE_UV_MIN_MAX_audioTex)
{
bool l9_116;
#if (SC_USE_CLAMP_TO_BORDER_audioTex)
{
l9_116=ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).x==3;
}
#else
{
l9_116=(int(SC_USE_CLAMP_TO_BORDER_audioTex)!=0);
}
#endif
float l9_117=l9_111;
float l9_118=1.0;
sc_ClampUV(l9_117,audioTexUvMinMax.x,audioTexUvMinMax.z,l9_116,l9_118);
float l9_119=l9_117;
float l9_120=l9_118;
bool l9_121;
#if (SC_USE_CLAMP_TO_BORDER_audioTex)
{
l9_121=ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).y==3;
}
#else
{
l9_121=(int(SC_USE_CLAMP_TO_BORDER_audioTex)!=0);
}
#endif
float l9_122=l9_113;
float l9_123=l9_120;
sc_ClampUV(l9_122,audioTexUvMinMax.y,audioTexUvMinMax.w,l9_121,l9_123);
l9_115=l9_123;
l9_114=vec2(l9_119,l9_122);
}
#else
{
l9_115=1.0;
l9_114=vec2(l9_111,l9_113);
}
#endif
vec2 l9_124=sc_TransformUV(l9_114,(int(SC_USE_UV_TRANSFORM_audioTex)!=0),audioTexTransform);
float l9_125=l9_124.x;
float l9_126=l9_115;
sc_SoftwareWrapLate(l9_125,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).x,l9_109,l9_126);
float l9_127=l9_124.y;
float l9_128=l9_126;
sc_SoftwareWrapLate(l9_127,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).y,l9_109,l9_128);
float l9_129=l9_128;
vec3 l9_130=sc_SamplingCoordsViewToGlobal(vec2(l9_125,l9_127),audioTexLayout,audioTexGetStereoViewIndex());
vec4 l9_131=texture(audioTexArrSC,l9_130,0.0);
vec4 l9_132;
#if (SC_USE_CLAMP_TO_BORDER_audioTex)
{
l9_132=mix(audioTexBorderColor,l9_131,vec4(l9_129));
}
#else
{
l9_132=l9_131;
}
#endif
l9_108=l9_132;
}
#else
{
bool l9_133=(int(SC_USE_CLAMP_TO_BORDER_audioTex)!=0)&&(!(int(SC_USE_UV_MIN_MAX_audioTex)!=0));
float l9_134=Interpolator_gInstanceRatio;
sc_SoftwareWrapEarly(l9_134,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).x);
float l9_135=l9_134;
float l9_136=Port_Value2_N005;
sc_SoftwareWrapEarly(l9_136,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).y);
float l9_137=l9_136;
vec2 l9_138;
float l9_139;
#if (SC_USE_UV_MIN_MAX_audioTex)
{
bool l9_140;
#if (SC_USE_CLAMP_TO_BORDER_audioTex)
{
l9_140=ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).x==3;
}
#else
{
l9_140=(int(SC_USE_CLAMP_TO_BORDER_audioTex)!=0);
}
#endif
float l9_141=l9_135;
float l9_142=1.0;
sc_ClampUV(l9_141,audioTexUvMinMax.x,audioTexUvMinMax.z,l9_140,l9_142);
float l9_143=l9_141;
float l9_144=l9_142;
bool l9_145;
#if (SC_USE_CLAMP_TO_BORDER_audioTex)
{
l9_145=ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).y==3;
}
#else
{
l9_145=(int(SC_USE_CLAMP_TO_BORDER_audioTex)!=0);
}
#endif
float l9_146=l9_137;
float l9_147=l9_144;
sc_ClampUV(l9_146,audioTexUvMinMax.y,audioTexUvMinMax.w,l9_145,l9_147);
l9_139=l9_147;
l9_138=vec2(l9_143,l9_146);
}
#else
{
l9_139=1.0;
l9_138=vec2(l9_135,l9_137);
}
#endif
vec2 l9_148=sc_TransformUV(l9_138,(int(SC_USE_UV_TRANSFORM_audioTex)!=0),audioTexTransform);
float l9_149=l9_148.x;
float l9_150=l9_139;
sc_SoftwareWrapLate(l9_149,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).x,l9_133,l9_150);
float l9_151=l9_148.y;
float l9_152=l9_150;
sc_SoftwareWrapLate(l9_151,ivec2(SC_SOFTWARE_WRAP_MODE_U_audioTex,SC_SOFTWARE_WRAP_MODE_V_audioTex).y,l9_133,l9_152);
float l9_153=l9_152;
vec3 l9_154=sc_SamplingCoordsViewToGlobal(vec2(l9_149,l9_151),audioTexLayout,audioTexGetStereoViewIndex());
vec4 l9_155=texture(audioTex,l9_154.xy,0.0);
vec4 l9_156;
#if (SC_USE_CLAMP_TO_BORDER_audioTex)
{
l9_156=mix(audioTexBorderColor,l9_155,vec4(l9_153));
}
#else
{
l9_156=l9_155;
}
#endif
l9_108=l9_156;
}
#endif
vec4 l9_157;
#if (gradientTexLayout==2)
{
bool l9_158=(int(SC_USE_CLAMP_TO_BORDER_gradientTex)!=0)&&(!(int(SC_USE_UV_MIN_MAX_gradientTex)!=0));
float l9_159=1.0;
sc_SoftwareWrapEarly(l9_159,ivec2(SC_SOFTWARE_WRAP_MODE_U_gradientTex,SC_SOFTWARE_WRAP_MODE_V_gradientTex).x);
float l9_160=l9_159;
float l9_161=l9_108.x;
sc_SoftwareWrapEarly(l9_161,ivec2(SC_SOFTWARE_WRAP_MODE_U_gradientTex,SC_SOFTWARE_WRAP_MODE_V_gradientTex).y);
float l9_162=l9_161;
vec2 l9_163;
float l9_164;
#if (SC_USE_UV_MIN_MAX_gradientTex)
{
bool l9_165;
#if (SC_USE_CLAMP_TO_BORDER_gradientTex)
{
l9_165=ivec2(SC_SOFTWARE_WRAP_MODE_U_gradientTex,SC_SOFTWARE_WRAP_MODE_V_gradientTex).x==3;
}
#else
{
l9_165=(int(SC_USE_CLAMP_TO_BORDER_gradientTex)!=0);
}
#endif
float l9_166=l9_160;
float l9_167=1.0;
sc_ClampUV(l9_166,gradientTexUvMinMax.x,gradientTexUvMinMax.z,l9_165,l9_167);
float l9_168=l9_166;
float l9_169=l9_167;
bool l9_170;
#if (SC_USE_CLAMP_TO_BORDER_gradientTex)
{
l9_170=ivec2(SC_SOFTWARE_WRAP_MODE_U_gradientTex,SC_SOFTWARE_WRAP_MODE_V_gradientTex).y==3;
}
#else
{
l9_170=(int(SC_USE_CLAMP_TO_BORDER_gradientTex)!=0);
}
#endif
float l9_171=l9_162;
float l9_172=l9_169;
sc_ClampUV(l9_171,gradientTexUvMinMax.y,gradientTexUvMinMax.w,l9_170,l9_172);
l9_164=l9_172;
l9_163=vec2(l9_168,l9_171);
}
#else
{
l9_164=1.0;
l9_163=vec2(l9_160,l9_162);
}
#endif
vec2 l9_173=sc_TransformUV(l9_163,(int(SC_USE_UV_TRANSFORM_gradientTex)!=0),gradientTexTransform);
float l9_174=l9_173.x;
float l9_175=l9_164;
sc_SoftwareWrapLate(l9_174,ivec2(SC_SOFTWARE_WRAP_MODE_U_gradientTex,SC_SOFTWARE_WRAP_MODE_V_gradientTex).x,l9_158,l9_175);
float l9_176=l9_173.y;
float l9_177=l9_175;
sc_SoftwareWrapLate(l9_176,ivec2(SC_SOFTWARE_WRAP_MODE_U_gradientTex,SC_SOFTWARE_WRAP_MODE_V_gradientTex).y,l9_158,l9_177);
float l9_178=l9_177;
vec3 l9_179=sc_SamplingCoordsViewToGlobal(vec2(l9_174,l9_176),gradientTexLayout,gradientTexGetStereoViewIndex());
vec4 l9_180=texture(gradientTexArrSC,l9_179,0.0);
vec4 l9_181;
#if (SC_USE_CLAMP_TO_BORDER_gradientTex)
{
l9_181=mix(gradientTexBorderColor,l9_180,vec4(l9_178));
}
#else
{
l9_181=l9_180;
}
#endif
l9_157=l9_181;
}
#else
{
bool l9_182=(int(SC_USE_CLAMP_TO_BORDER_gradientTex)!=0)&&(!(int(SC_USE_UV_MIN_MAX_gradientTex)!=0));
float l9_183=1.0;
sc_SoftwareWrapEarly(l9_183,ivec2(SC_SOFTWARE_WRAP_MODE_U_gradientTex,SC_SOFTWARE_WRAP_MODE_V_gradientTex).x);
float l9_184=l9_183;
float l9_185=l9_108.x;
sc_SoftwareWrapEarly(l9_185,ivec2(SC_SOFTWARE_WRAP_MODE_U_gradientTex,SC_SOFTWARE_WRAP_MODE_V_gradientTex).y);
float l9_186=l9_185;
vec2 l9_187;
float l9_188;
#if (SC_USE_UV_MIN_MAX_gradientTex)
{
bool l9_189;
#if (SC_USE_CLAMP_TO_BORDER_gradientTex)
{
l9_189=ivec2(SC_SOFTWARE_WRAP_MODE_U_gradientTex,SC_SOFTWARE_WRAP_MODE_V_gradientTex).x==3;
}
#else
{
l9_189=(int(SC_USE_CLAMP_TO_BORDER_gradientTex)!=0);
}
#endif
float l9_190=l9_184;
float l9_191=1.0;
sc_ClampUV(l9_190,gradientTexUvMinMax.x,gradientTexUvMinMax.z,l9_189,l9_191);
float l9_192=l9_190;
float l9_193=l9_191;
bool l9_194;
#if (SC_USE_CLAMP_TO_BORDER_gradientTex)
{
l9_194=ivec2(SC_SOFTWARE_WRAP_MODE_U_gradientTex,SC_SOFTWARE_WRAP_MODE_V_gradientTex).y==3;
}
#else
{
l9_194=(int(SC_USE_CLAMP_TO_BORDER_gradientTex)!=0);
}
#endif
float l9_195=l9_186;
float l9_196=l9_193;
sc_ClampUV(l9_195,gradientTexUvMinMax.y,gradientTexUvMinMax.w,l9_194,l9_196);
l9_188=l9_196;
l9_187=vec2(l9_192,l9_195);
}
#else
{
l9_188=1.0;
l9_187=vec2(l9_184,l9_186);
}
#endif
vec2 l9_197=sc_TransformUV(l9_187,(int(SC_USE_UV_TRANSFORM_gradientTex)!=0),gradientTexTransform);
float l9_198=l9_197.x;
float l9_199=l9_188;
sc_SoftwareWrapLate(l9_198,ivec2(SC_SOFTWARE_WRAP_MODE_U_gradientTex,SC_SOFTWARE_WRAP_MODE_V_gradientTex).x,l9_182,l9_199);
float l9_200=l9_197.y;
float l9_201=l9_199;
sc_SoftwareWrapLate(l9_200,ivec2(SC_SOFTWARE_WRAP_MODE_U_gradientTex,SC_SOFTWARE_WRAP_MODE_V_gradientTex).y,l9_182,l9_201);
float l9_202=l9_201;
vec3 l9_203=sc_SamplingCoordsViewToGlobal(vec2(l9_198,l9_200),gradientTexLayout,gradientTexGetStereoViewIndex());
vec4 l9_204=texture(gradientTex,l9_203.xy,0.0);
vec4 l9_205;
#if (SC_USE_CLAMP_TO_BORDER_gradientTex)
{
l9_205=mix(gradientTexBorderColor,l9_204,vec4(l9_202));
}
#else
{
l9_205=l9_204;
}
#endif
l9_157=l9_205;
}
#endif
l9_51=l9_157;
}
#endif
l9_1=l9_51;
}
#endif
l9_0=l9_1;
}
#endif
#if (sc_BlendMode_AlphaTest)
{
if (l9_0.w<alphaTestThreshold)
{
discard;
}
}
#endif
#if (ENABLE_STIPPLE_PATTERN_TEST)
{
if (l9_0.w<((mod(dot(floor(mod(gl_FragCoord.xy,vec2(4.0))),vec2(4.0,1.0))*9.0,16.0)+1.0)/17.0))
{
discard;
}
}
#endif
vec4 l9_206;
#if (sc_ProjectiveShadowsCaster)
{
float l9_207;
#if (((sc_BlendMode_Normal||sc_BlendMode_AlphaToCoverage)||sc_BlendMode_PremultipliedAlphaHardware)||sc_BlendMode_PremultipliedAlphaAuto)
{
l9_207=l9_0.w;
}
#else
{
float l9_208;
#if (sc_BlendMode_PremultipliedAlpha)
{
l9_208=clamp(l9_0.w*2.0,0.0,1.0);
}
#else
{
float l9_209;
#if (sc_BlendMode_AddWithAlphaFactor)
{
l9_209=clamp(dot(l9_0.xyz,vec3(l9_0.w)),0.0,1.0);
}
#else
{
float l9_210;
#if (sc_BlendMode_AlphaTest)
{
l9_210=1.0;
}
#else
{
float l9_211;
#if (sc_BlendMode_Multiply)
{
l9_211=(1.0-dot(l9_0.xyz,vec3(0.33333001)))*l9_0.w;
}
#else
{
float l9_212;
#if (sc_BlendMode_MultiplyOriginal)
{
l9_212=(1.0-clamp(dot(l9_0.xyz,vec3(1.0)),0.0,1.0))*l9_0.w;
}
#else
{
float l9_213;
#if (sc_BlendMode_ColoredGlass)
{
l9_213=clamp(dot(l9_0.xyz,vec3(1.0)),0.0,1.0)*l9_0.w;
}
#else
{
float l9_214;
#if (sc_BlendMode_Add)
{
l9_214=clamp(dot(l9_0.xyz,vec3(1.0)),0.0,1.0);
}
#else
{
float l9_215;
#if (sc_BlendMode_AddWithAlphaFactor)
{
l9_215=clamp(dot(l9_0.xyz,vec3(1.0)),0.0,1.0)*l9_0.w;
}
#else
{
float l9_216;
#if (sc_BlendMode_Screen)
{
l9_216=dot(l9_0.xyz,vec3(0.33333001))*l9_0.w;
}
#else
{
float l9_217;
#if (sc_BlendMode_Min)
{
l9_217=1.0-clamp(dot(l9_0.xyz,vec3(1.0)),0.0,1.0);
}
#else
{
float l9_218;
#if (sc_BlendMode_Max)
{
l9_218=clamp(dot(l9_0.xyz,vec3(1.0)),0.0,1.0);
}
#else
{
l9_218=1.0;
}
#endif
l9_217=l9_218;
}
#endif
l9_216=l9_217;
}
#endif
l9_215=l9_216;
}
#endif
l9_214=l9_215;
}
#endif
l9_213=l9_214;
}
#endif
l9_212=l9_213;
}
#endif
l9_211=l9_212;
}
#endif
l9_210=l9_211;
}
#endif
l9_209=l9_210;
}
#endif
l9_208=l9_209;
}
#endif
l9_207=l9_208;
}
#endif
l9_206=vec4(mix(sc_ShadowColor.xyz,sc_ShadowColor.xyz*l9_0.xyz,vec3(sc_ShadowColor.w)),sc_ShadowDensity*l9_207);
}
#else
{
vec4 l9_219;
#if (sc_RenderAlphaToColor)
{
l9_219=vec4(l9_0.w);
}
#else
{
vec4 l9_220;
#if (sc_BlendMode_Custom)
{
vec4 l9_221;
#if (sc_FramebufferFetch)
{
l9_221=sc_readFragData0();
}
#else
{
vec2 l9_222=sc_ScreenCoordsGlobalToView(gl_FragCoord.xy*sc_CurrentRenderTargetDims.zw);
vec4 l9_223;
#if (sc_ScreenTextureLayout==2)
{
l9_223=texture(sc_ScreenTextureArrSC,sc_SamplingCoordsViewToGlobal(l9_222,sc_ScreenTextureLayout,sc_ScreenTextureGetStereoViewIndex()),0.0);
}
#else
{
l9_223=texture(sc_ScreenTexture,sc_SamplingCoordsViewToGlobal(l9_222,sc_ScreenTextureLayout,sc_ScreenTextureGetStereoViewIndex()).xy,0.0);
}
#endif
l9_221=l9_223;
}
#endif
vec3 l9_224=mix(l9_221.xyz,definedBlend(l9_221.xyz,l9_0.xyz).xyz,vec3(l9_0.w));
vec4 l9_225=vec4(l9_224.x,l9_224.y,l9_224.z,vec4(0.0).w);
l9_225.w=1.0;
l9_220=l9_225;
}
#else
{
vec4 l9_226;
#if (sc_Voxelization)
{
l9_226=vec4(varScreenPos.xyz,1.0);
}
#else
{
vec4 l9_227;
#if (sc_OutputBounds)
{
float l9_228=clamp(abs(gl_FragCoord.z),0.0,1.0);
l9_227=vec4(l9_228,1.0-l9_228,1.0,1.0);
}
#else
{
vec4 l9_229;
#if (sc_BlendMode_MultiplyOriginal)
{
l9_229=vec4(mix(vec3(1.0),l9_0.xyz,vec3(l9_0.w)),l9_0.w);
}
#else
{
vec4 l9_230;
#if (sc_BlendMode_Screen||sc_BlendMode_PremultipliedAlphaAuto)
{
float l9_231;
#if (sc_BlendMode_PremultipliedAlphaAuto)
{
l9_231=clamp(l9_0.w,0.0,1.0);
}
#else
{
l9_231=l9_0.w;
}
#endif
l9_230=vec4(l9_0.xyz*l9_231,l9_231);
}
#else
{
l9_230=l9_0;
}
#endif
l9_229=l9_230;
}
#endif
l9_227=l9_229;
}
#endif
l9_226=l9_227;
}
#endif
l9_220=l9_226;
}
#endif
l9_219=l9_220;
}
#endif
l9_206=l9_219;
}
#endif
vec4 l9_232;
if (PreviewEnabled==1)
{
vec4 l9_233;
if (((PreviewVertexSaved*1.0)!=0.0) ? true : false)
{
l9_233=PreviewVertexColor;
}
else
{
l9_233=vec4(0.0);
}
l9_232=l9_233;
}
else
{
l9_232=l9_206;
}
vec4 l9_234=sc_OutputMotionVectorIfNeeded(max(l9_232,vec4(0.0)));
vec4 l9_235=clamp(l9_234,vec4(0.0),vec4(1.0));
#if (sc_OITDepthBoundsPass)
{
#if (sc_OITDepthBoundsPass)
{
float l9_236=clamp(viewSpaceDepth()/1000.0,0.0,1.0);
sc_writeFragData0(vec4(max(0.0,1.0-(l9_236-0.0039215689)),min(1.0,l9_236+0.0039215689),0.0,0.0));
}
#endif
}
#else
{
#if (sc_OITDepthPrepass)
{
sc_writeFragData0(vec4(1.0));
}
#else
{
#if (sc_OITDepthGatherPass)
{
#if (sc_OITDepthGatherPass)
{
vec2 l9_237=sc_ScreenCoordsGlobalToView(gl_FragCoord.xy*sc_CurrentRenderTargetDims.zw);
#if (sc_OITMaxLayers4Plus1)
{
if ((gl_FragCoord.z-texture(sc_OITFrontDepthTexture,l9_237).x)<=getFrontLayerZTestEpsilon())
{
discard;
}
}
#endif
int l9_238=encodeDepth(viewSpaceDepth(),texture(sc_OITFilteredDepthBoundsTexture,l9_237).xy);
float l9_239=packValue(l9_238);
int l9_246=int(l9_235.w*255.0);
float l9_247=packValue(l9_246);
sc_writeFragData0(vec4(packValue(l9_238),packValue(l9_238),packValue(l9_238),packValue(l9_238)));
}
#endif
}
#else
{
#if (sc_OITCompositingPass)
{
#if (sc_OITCompositingPass)
{
vec2 l9_250=sc_ScreenCoordsGlobalToView(gl_FragCoord.xy*sc_CurrentRenderTargetDims.zw);
#if (sc_OITMaxLayers4Plus1)
{
if ((gl_FragCoord.z-texture(sc_OITFrontDepthTexture,l9_250).x)<=getFrontLayerZTestEpsilon())
{
discard;
}
}
#endif
int l9_251[8];
int l9_252[8];
int l9_253=0;
for (int snapLoopIndex=0; snapLoopIndex==0; snapLoopIndex+=0)
{
if (l9_253<8)
{
l9_251[l9_253]=0;
l9_252[l9_253]=0;
l9_253++;
continue;
}
else
{
break;
}
}
int l9_254;
#if (sc_OITMaxLayers8)
{
l9_254=2;
}
#else
{
l9_254=1;
}
#endif
int l9_255=0;
for (int snapLoopIndex=0; snapLoopIndex==0; snapLoopIndex+=0)
{
if (l9_255<l9_254)
{
vec4 l9_256;
vec4 l9_257;
vec4 l9_258;
if (l9_255==0)
{
l9_258=texture(sc_OITAlpha0,l9_250);
l9_257=texture(sc_OITDepthLow0,l9_250);
l9_256=texture(sc_OITDepthHigh0,l9_250);
}
else
{
l9_258=vec4(0.0);
l9_257=vec4(0.0);
l9_256=vec4(0.0);
}
vec4 l9_259;
vec4 l9_260;
vec4 l9_261;
if (l9_255==1)
{
l9_261=texture(sc_OITAlpha1,l9_250);
l9_260=texture(sc_OITDepthLow1,l9_250);
l9_259=texture(sc_OITDepthHigh1,l9_250);
}
else
{
l9_261=l9_258;
l9_260=l9_257;
l9_259=l9_256;
}
if (any(notEqual(l9_259,vec4(0.0)))||any(notEqual(l9_260,vec4(0.0))))
{
int l9_262[8]=l9_251;
unpackValues(l9_259.w,l9_255,l9_262);
unpackValues(l9_259.z,l9_255,l9_262);
unpackValues(l9_259.y,l9_255,l9_262);
unpackValues(l9_259.x,l9_255,l9_262);
unpackValues(l9_260.w,l9_255,l9_262);
unpackValues(l9_260.z,l9_255,l9_262);
unpackValues(l9_260.y,l9_255,l9_262);
unpackValues(l9_260.x,l9_255,l9_262);
int l9_271[8]=l9_252;
unpackValues(l9_261.w,l9_255,l9_271);
unpackValues(l9_261.z,l9_255,l9_271);
unpackValues(l9_261.y,l9_255,l9_271);
unpackValues(l9_261.x,l9_255,l9_271);
}
l9_255++;
continue;
}
else
{
break;
}
}
vec4 l9_276=texture(sc_OITFilteredDepthBoundsTexture,l9_250);
vec2 l9_277=l9_276.xy;
int l9_278;
#if (sc_SkinBonesCount>0)
{
l9_278=encodeDepth(((1.0-l9_276.x)*1000.0)+getDepthOrderingEpsilon(),l9_277);
}
#else
{
l9_278=0;
}
#endif
int l9_279=encodeDepth(viewSpaceDepth(),l9_277);
vec4 l9_280;
l9_280=l9_235*l9_235.w;
vec4 l9_281;
int l9_282=0;
for (int snapLoopIndex=0; snapLoopIndex==0; snapLoopIndex+=0)
{
if (l9_282<8)
{
int l9_283=l9_251[l9_282];
int l9_284=l9_279-l9_278;
bool l9_285=l9_283<l9_284;
bool l9_286;
if (l9_285)
{
l9_286=l9_251[l9_282]>0;
}
else
{
l9_286=l9_285;
}
if (l9_286)
{
vec3 l9_287=l9_280.xyz*(1.0-(float(l9_252[l9_282])/255.0));
l9_281=vec4(l9_287.x,l9_287.y,l9_287.z,l9_280.w);
}
else
{
l9_281=l9_280;
}
l9_280=l9_281;
l9_282++;
continue;
}
else
{
break;
}
}
sc_writeFragData0(l9_280);
#if (sc_OITMaxLayersVisualizeLayerCount)
{
discard;
}
#endif
}
#endif
}
#else
{
#if (sc_OITFrontLayerPass)
{
#if (sc_OITFrontLayerPass)
{
if (abs(gl_FragCoord.z-texture(sc_OITFrontDepthTexture,sc_ScreenCoordsGlobalToView(gl_FragCoord.xy*sc_CurrentRenderTargetDims.zw)).x)>getFrontLayerZTestEpsilon())
{
discard;
}
sc_writeFragData0(l9_235);
}
#endif
}
#else
{
sc_writeFragData0(l9_234);
}
#endif
}
#endif
}
#endif
}
#endif
}
#endif
}
#endif // #elif defined FRAGMENT_SHADER // #if defined VERTEX_SHADER
