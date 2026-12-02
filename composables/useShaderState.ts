export const useShaderState = () => {
    const targetOffset = useState('shader-offset', () => ({ x: 0.0, y: 0.0 }))
    const targetIntensity = useState('shader-intensity', () => 1.0)

    const setSceneMode = (mode: 'home' | 'work' | 'about' | 'contact') => {
        if (mode === 'home') {
            targetOffset.value = { x: 0.0, y: 0.0 }
            targetIntensity.value = 1.0
        } else if (mode === 'work') {
            targetOffset.value = { x: 0.35, y: 0.2 }
            targetIntensity.value = 0.55
        } else if (mode === 'about') {
            targetOffset.value = { x: -0.3, y: -0.1 }
            targetIntensity.value = 0.75
        } else {
            targetOffset.value = { x: 0.0, y: -0.25 }
            targetIntensity.value = 0.85
        }  
    }
        return { targetOffset, targetIntensity, setSceneMode }
}