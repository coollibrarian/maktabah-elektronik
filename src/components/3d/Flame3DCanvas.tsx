import React, { useEffect, useRef } from 'react';
import * as THREE from 'three';

interface Flame3DCanvasProps {
  isActive?: boolean;
  size?: number;
}

export function Flame3DCanvas({ isActive = true, size = 110 }: Flame3DCanvasProps) {
  const mountRef = useRef<HTMLDivElement>(null);
  const rendererRef = useRef<THREE.WebGLRenderer | null>(null);

  useEffect(() => {
    const container = mountRef.current;
    if (!container) return;

    const width = size;
    const height = size;

    // Scene & Camera
    const scene = new THREE.Scene();
    const camera = new THREE.PerspectiveCamera(38, width / height, 0.1, 10);
    camera.position.set(0, 0.45, 2.0);

    // Renderer (Lightweight WebGL)
    const renderer = new THREE.WebGLRenderer({ alpha: true, antialias: true });
    rendererRef.current = renderer;
    renderer.setSize(width, height);
    renderer.setPixelRatio(Math.min(window.devicePixelRatio, 1.5));
    container.appendChild(renderer.domElement);

    // Lighting
    const ambientLight = new THREE.AmbientLight(0xffffff, isActive ? 1.5 : 0.4);
    scene.add(ambientLight);

    const pointLight = new THREE.PointLight(isActive ? 0xffaa00 : 0x222222, isActive ? 3.5 : 0.2, 5);
    pointLight.position.set(0, 0.4, 0.6);
    scene.add(pointLight);

    // 1. OBOR EMAS / BRONZE TORCH (Gagang & Cawan Obor dari gambar referensi)
    const torchGroup = new THREE.Group();
    torchGroup.position.y = -0.3;

    // Cawan Obor Utama (Torch Cup)
    const cupGeo = new THREE.CylinderGeometry(0.28, 0.15, 0.32, 16);
    const torchMat = new THREE.MeshStandardMaterial({
      color: 0x8c6218,
      metalness: 0.85,
      roughness: 0.25
    });
    const cup = new THREE.Mesh(cupGeo, torchMat);
    cup.position.y = 0.16;
    torchGroup.add(cup);

    // Ring Cawan Atas (Gold Lip)
    const lipGeo = new THREE.TorusGeometry(0.28, 0.03, 10, 24);
    const lipMat = new THREE.MeshStandardMaterial({ color: 0xd9b76a, metalness: 0.9, roughness: 0.15 });
    const lip = new THREE.Mesh(lipGeo, lipMat);
    lip.rotation.x = Math.PI / 2;
    lip.position.y = 0.32;
    torchGroup.add(lip);

    // Gagang Obor (Torch Handle)
    const handleGeo = new THREE.CylinderGeometry(0.08, 0.06, 0.4, 12);
    const handle = new THREE.Mesh(handleGeo, torchMat);
    handle.position.y = -0.15;
    torchGroup.add(handle);

    scene.add(torchGroup);

    // 2. LAYERED FLAME MESH (Api 3D Berlapis)
    const flameGroup = new THREE.Group();
    flameGroup.position.y = 0.05;

    // Inner Flame Core (Inti Api Kuning Terang)
    const innerGeo = new THREE.ConeGeometry(0.18, 0.55, 16);
    const innerMat = new THREE.MeshStandardMaterial({
      color: isActive ? 0xfff066 : 0x444444,
      emissive: isActive ? 0xffbb00 : 0x111111,
      emissiveIntensity: isActive ? 1.8 : 0.1,
      transparent: true,
      opacity: isActive ? 0.95 : 0.4
    });
    const innerFlame = new THREE.Mesh(innerGeo, innerMat);
    innerFlame.position.y = 0.3;
    flameGroup.add(innerFlame);

    // Outer Flame Layer (Lapisan Api Oranye Merah Transparan)
    const outerGeo = new THREE.ConeGeometry(0.26, 0.72, 16);
    const outerMat = new THREE.MeshStandardMaterial({
      color: isActive ? 0xff4400 : 0x222222,
      emissive: isActive ? 0xcc2200 : 0x050505,
      emissiveIntensity: isActive ? 1.3 : 0.1,
      transparent: true,
      opacity: isActive ? 0.65 : 0.2,
      blending: THREE.AdditiveBlending
    });
    const outerFlame = new THREE.Mesh(outerGeo, outerMat);
    outerFlame.position.y = 0.38;
    flameGroup.add(outerFlame);

    scene.add(flameGroup);

    // 3. SPARKLE PARTICLES (Percikan Cahaya Mengambang)
    const particleCount = isActive ? 24 : 0;
    const particleGeo = new THREE.BufferGeometry();
    const particlePos = new Float32Array(particleCount * 3);
    for (let p = 0; p < particleCount * 3; p += 3) {
      particlePos[p] = (Math.random() - 0.5) * 0.35;
      particlePos[p + 1] = Math.random() * 0.7 + 0.2;
      particlePos[p + 2] = (Math.random() - 0.5) * 0.35;
    }
    particleGeo.setAttribute('position', new THREE.BufferAttribute(particlePos, 3));
    const particleMat = new THREE.PointsMaterial({
      color: 0xffd700,
      size: 0.035,
      transparent: true,
      opacity: 0.85,
      blending: THREE.AdditiveBlending
    });
    const particles = new THREE.Points(particleGeo, particleMat);
    scene.add(particles);

    // Animation Loop
    let reqId: number;
    let clock = new THREE.Clock();

    const animate = () => {
      reqId = requestAnimationFrame(animate);
      const time = clock.getElapsedTime();

      if (isActive) {
        // Flickering Flame Motion
        innerFlame.scale.x = 1 + Math.sin(time * 12) * 0.08;
        innerFlame.scale.z = 1 + Math.cos(time * 10) * 0.08;
        innerFlame.rotation.y = Math.sin(time * 4) * 0.15;

        outerFlame.scale.x = 1 + Math.cos(time * 9) * 0.12;
        outerFlame.scale.z = 1 + Math.sin(time * 11) * 0.12;
        outerFlame.rotation.y = -Math.cos(time * 3) * 0.2;

        torchGroup.rotation.y = time * 0.25;

        // Sparkle particles rising
        const posArr = particleGeo.attributes.position.array as Float32Array;
        for (let i = 1; i < particleCount * 3; i += 3) {
          posArr[i] += 0.008;
          if (posArr[i] > 1.0) {
            posArr[i] = 0.2;
            posArr[i - 1] = (Math.random() - 0.5) * 0.3;
          }
        }
        particleGeo.attributes.position.needsUpdate = true;
      }

      renderer.render(scene, camera);
    };

    animate();

    return () => {
      cancelAnimationFrame(reqId);
      cupGeo.dispose();
      torchMat.dispose();
      lipGeo.dispose();
      lipMat.dispose();
      handleGeo.dispose();
      innerGeo.dispose();
      innerMat.dispose();
      outerGeo.dispose();
      outerMat.dispose();
      particleGeo.dispose();
      particleMat.dispose();
      renderer.dispose();
      if (container.contains(renderer.domElement)) {
        container.removeChild(renderer.domElement);
      }
    };
  }, [isActive, size]);

  return (
    <div
      ref={mountRef}
      className="relative flex items-center justify-center shrink-0 select-none"
      style={{ width: size, height: size }}
    />
  );
}
