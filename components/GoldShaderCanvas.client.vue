<script setup lang="ts">
import * as THREE from 'three'
import { EffectComposer } from 'three/examples/jsm/postprocessing/EffectComposer.js'
import { RenderPass } from 'three/examples/jsm/postprocessing/RenderPass.js'
import { UnrealBloomPass } from 'three/examples/jsm/postprocessing/UnrealBloomPass.js'

import vertexShader from '~/assets/shaders/vertex.glsl'
import fragmentShader from '~/assets/shaders/fragment.glsl'

const canvas = ref<HTMLCanvasElement | null>(null)
const { targetOffset, targetIntensity } = useShaderState()

let animationFrameId: number | undefined
let renderer: THREE.WebGLRenderer | undefined
let composer: EffectComposer | undefined
let geometry: THREE.PlaneGeometry | undefined
let material: THREE.ShaderMaterial | undefined
let handleResize: (() => void) | undefined
let handleMouseMove: ((event: MouseEvent) => void) | undefined

const initScene = (canvasEl: HTMLCanvasElement) => {
    if (renderer) return

    const scene = new THREE.Scene()
    const camera = new THREE.OrthographicCamera(-1, 1, 1, -1, 0, 1)

    renderer = new THREE.WebGLRenderer({
        canvas: canvasEl,
        antialias: true,
        powerPreference: 'high-performance',
    })

    renderer.setSize(window.innerWidth, window.innerHeight)
    renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2))
    renderer.toneMapping = THREE.ReinhardToneMapping

    const uniforms = {
        u_time: { value: 0 },
        u_resolution: {
            value: new THREE.Vector2(window.innerWidth, window.innerHeight),
        },
        u_mouse: { value: new THREE.Vector2(0.5, 0.5) },
        u_offset: { value: new THREE.Vector2(0, 0) },
        u_intensity: { value: 1 },
    }

    geometry = new THREE.PlaneGeometry(2, 2)
    material = new THREE.ShaderMaterial({
        vertexShader,
        fragmentShader,
        uniforms,
    })

    scene.add(new THREE.Mesh(geometry, material))

    composer = new EffectComposer(renderer)
    composer.addPass(new RenderPass(scene, camera))

    const bloomPass = new UnrealBloomPass(
        new THREE.Vector2(window.innerWidth, window.innerHeight),
        0.4,
        0.3,
        0.5,
    )
    composer.addPass(bloomPass)

    handleResize = () => {
        if (!renderer || !composer) return

        const width = window.innerWidth
        const height = window.innerHeight

        renderer.setSize(width, height)
        renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2))
        composer.setSize(width, height)
        uniforms.u_resolution.value.set(width, height)
    }

    handleMouseMove = (event: MouseEvent) => {
        uniforms.u_mouse.value.set(
            event.clientX / window.innerWidth,
            1 - event.clientY / window.innerHeight,
        )
    }

    window.addEventListener('resize', handleResize)
    window.addEventListener('mousemove', handleMouseMove)

    const timer = new THREE.Timer()

    const animate = () => {
        animationFrameId = requestAnimationFrame(animate)
        timer.update()
        uniforms.u_time.value = timer.getElapsed()

        uniforms.u_offset.value.x +=
            (targetOffset.value.x - uniforms.u_offset.value.x) * 0.05
        uniforms.u_offset.value.y +=
            (targetOffset.value.y - uniforms.u_offset.value.y) * 0.05
        uniforms.u_intensity.value +=
            (targetIntensity.value - uniforms.u_intensity.value) * 0.05

        composer?.render()
    }

    animate()
}

onMounted(() => {
    if (canvas.value) initScene(canvas.value)
})

watch(canvas, (el) => {
    if (el) initScene(el)
})

onBeforeUnmount(() => {
    if (animationFrameId !== undefined) {
        cancelAnimationFrame(animationFrameId)
    }

    if (handleResize) {
        window.removeEventListener('resize', handleResize)
    }

    if (handleMouseMove) {
        window.removeEventListener('mousemove', handleMouseMove)
    }

    geometry?.dispose()
    material?.dispose()
    composer?.dispose()
    renderer?.dispose()
})
</script>

<template>
    <canvas
        ref="canvas"
        aria-hidden="true"
        class="pointer-events-none fixed inset-0 z-0 h-dvh w-full"
    />
</template>