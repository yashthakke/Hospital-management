<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Follow-up Details | Smart Hospital</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
             background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
}
            min-height: 100vh;
            padding: 60px 40px;
            color: #fff;
            position: relative;
            overflow-x: hidden;
        }

        /* Animated Background Particles */
        .bg-particles {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            overflow: hidden;
            z-index: 0;
            pointer-events: none;
        }

        .particle {
            position: absolute;
            width: 3px;
            height: 3px;
            background: rgba(102, 126, 234, 0.5);
            border-radius: 50%;
            animation: float-particle 20s infinite;
        }

        .particle:nth-child(1) { left: 10%; animation-delay: 0s; }
        .particle:nth-child(2) { left: 20%; animation-delay: 2s; }
        .particle:nth-child(3) { left: 30%; animation-delay: 4s; }
        .particle:nth-child(4) { left: 40%; animation-delay: 1s; }
        .particle:nth-child(5) { left: 50%; animation-delay: 3s; }
        .particle:nth-child(6) { left: 60%; animation-delay: 5s; }
        .particle:nth-child(7) { left: 70%; animation-delay: 2.5s; }
        .particle:nth-child(8) { left: 80%; animation-delay: 4.5s; }

        @keyframes float-particle {
            0%, 100% {
                transform: translateY(100vh) scale(0);
                opacity: 0;
            }
            10% {
                opacity: 1;
            }
            90% {
                opacity: 1;
            }
            100% {
                transform: translateY(-100vh) scale(1);
            }
        }

        .container {
            max-width: 1600px;
            margin: 0 auto;
            position: relative;
            z-index: 1;
        }

        /* Loading Overlay */
        .loading-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(135deg, rgba(15, 12, 41, 0.98), rgba(48, 43, 99, 0.98));
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            z-index: 9999;
            opacity: 1;
            transition: opacity 0.6s ease, visibility 0.6s ease;
        }

        .loading-overlay.hidden {
            opacity: 0;
            visibility: hidden;
        }

        .loader-medical {
            position: relative;
            width: 140px;
            height: 140px;
            margin-bottom: 40px;
        }

        .loader-ring-outer {
            position: absolute;
            width: 100%;
            height: 100%;
            border: 5px solid transparent;
            border-top-color: #667eea;
            border-right-color: #764ba2;
            border-radius: 50%;
            animation: spin-loader 1.5s cubic-bezier(0.68, -0.55, 0.265, 1.55) infinite;
        }

        .loader-ring-inner {
            position: absolute;
            width: 80%;
            height: 80%;
            top: 10%;
            left: 10%;
            border: 5px solid transparent;
            border-bottom-color: #f093fb;
            border-left-color: #f5576c;
            border-radius: 50%;
            animation: spin-loader-reverse 2s cubic-bezier(0.68, -0.55, 0.265, 1.55) infinite;
        }

        .loader-icon-medical {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            font-size: 3.5rem;
            color: white;
            animation: pulse-beat 1.5s ease-in-out infinite;
        }

        @keyframes spin-loader {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        @keyframes spin-loader-reverse {
            0% { transform: rotate(360deg); }
            100% { transform: rotate(0deg); }
        }

        @keyframes pulse-beat {
            0%, 100% { 
                transform: translate(-50%, -50%) scale(1);
                filter: drop-shadow(0 0 10px rgba(102, 126, 234, 0.5));
            }
            50% { 
                transform: translate(-50%, -50%) scale(1.15);
                filter: drop-shadow(0 0 20px rgba(102, 126, 234, 0.8));
            }
        }

        .loading-text {
            font-size: 1.8rem;
            font-weight: 700;
            margin-bottom: 15px;
            background: linear-gradient(135deg, #667eea, #764ba2, #f093fb);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            animation: shimmer-text 3s ease-in-out infinite;
        }

        .loading-subtext {
            font-size: 1.1rem;
            color: rgba(255, 255, 255, 0.7);
            animation: fadeInOut 2s ease-in-out infinite;
        }

        @keyframes shimmer-text {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.6; }
        }

        @keyframes fadeInOut {
            0%, 100% { opacity: 0.5; }
            50% { opacity: 1; }
        }

        /* Animated Header */
        .hero-header {
            text-align: center;
            margin-bottom: 80px;
            animation: fadeInDown 1s ease;
            position: relative;
        }

        .hero-header::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            width: 600px;
            height: 600px;
            background: radial-gradient(circle, rgba(102, 126, 234, 0.1) 0%, transparent 70%);
            border-radius: 50%;
            z-index: -1;
            animation: pulse-glow 4s ease-in-out infinite;
        }

        @keyframes pulse-glow {
            0%, 100% { transform: translate(-50%, -50%) scale(1); opacity: 0.5; }
            50% { transform: translate(-50%, -50%) scale(1.1); opacity: 0.8; }
        }

        .hero-header h1 {
            font-size: 3.8rem;
            font-weight: 900;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 20px;
            letter-spacing: -2px;
            position: relative;
            display: inline-block;
        }

        .hero-header h1 i {
            background: linear-gradient(135deg, #667eea, #f093fb);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            animation: rotate-icon 3s ease-in-out infinite;
            display: inline-block;
        }

        @keyframes rotate-icon {
            0%, 100% { transform: rotate(0deg); }
            50% { transform: rotate(10deg); }
        }

        .hero-subtitle {
            font-size: 1.4rem;
            color: rgba(255, 255, 255, 0.8);
            font-weight: 400;
            text-shadow: 0 2px 10px rgba(0, 0, 0, 0.3);
        }

        /* Timeline Layout */
        .timeline-container {
            position: relative;
            padding-left: 100px;
        }

        .timeline-line {
            position: absolute;
            left: 50px;
            top: 0;
            bottom: 0;
            width: 5px;
            background: linear-gradient(180deg, 
                #667eea 0%, 
                #764ba2 25%, 
                #f093fb 50%, 
                #4facfe 75%, 
                #43e97b 100%
            );
            border-radius: 3px;
            box-shadow: 0 0 20px rgba(102, 126, 234, 0.5);
            animation: glow-line 3s ease-in-out infinite;
        }

        @keyframes glow-line {
            0%, 100% { box-shadow: 0 0 20px rgba(102, 126, 234, 0.5); }
            50% { box-shadow: 0 0 30px rgba(102, 126, 234, 0.8); }
        }

        .timeline-section {
            position: relative;
            margin-bottom: 80px;
            animation: slideInRight 1s ease;
        }

        .timeline-marker {
            position: absolute;
            left: -72px;
            top: 20px;
            width: 65px;
            height: 65px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            color: white;
            box-shadow: 0 0 40px rgba(102, 126, 234, 0.6);
            z-index: 2;
            animation: bounce-marker 2s ease-in-out infinite;
            transition: all 0.3s ease;
        }

        .timeline-marker:hover {
            transform: scale(1.2) rotate(10deg);
            box-shadow: 0 0 50px rgba(102, 126, 234, 0.9);
        }

        @keyframes bounce-marker {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-10px); }
        }

        .marker-patient { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); }
        .marker-doctor { background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%); }
        .marker-appointment { background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%); }
        .marker-medicines { background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%); }
        .marker-tests { background: linear-gradient(135deg, #fa709a 0%, #fee140 100%); }

        /* Content Blocks */
        .content-block {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(30px);
            border: 2px solid rgba(255, 255, 255, 0.1);
            border-radius: 30px;
            padding: 50px;
            position: relative;
            overflow: hidden;
            transition: all 0.5s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        }

        .content-block::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.1), transparent);
            transition: left 0.7s ease;
        }

        .content-block:hover::before {
            left: 100%;
        }

        .content-block::after {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 6px;
            background: linear-gradient(90deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
            transform: scaleX(0);
            transform-origin: left;
            transition: transform 0.5s ease;
        }

        .content-block:hover::after {
            transform: scaleX(1);
        }

        .content-block:hover {
            transform: translateX(15px) scale(1.02);
            background: rgba(255, 255, 255, 0.1);
            box-shadow: 0 30px 70px rgba(0, 0, 0, 0.5);
            border-color: rgba(102, 126, 234, 0.5);
        }

        .section-title {
            font-size: 2.4rem;
            font-weight: 800;
            margin-bottom: 40px;
            display: flex;
            align-items: center;
            gap: 20px;
            color: #fff;
            position: relative;
        }

        .section-title i {
            font-size: 2rem;
            animation: bounce-icon 2s ease-in-out infinite;
        }

        @keyframes bounce-icon {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-5px); }
        }

        .title-line {
            flex: 1;
            height: 3px;
            background: linear-gradient(90deg, rgba(102, 126, 234, 0.6) 0%, transparent 100%);
            position: relative;
            overflow: hidden;
        }

        .title-line::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.5), transparent);
            animation: slide-line 2s ease-in-out infinite;
        }

        @keyframes slide-line {
            0% { left: -100%; }
            100% { left: 100%; }
        }

        /* Info Rows */
        .info-rows {
            display: grid;
            gap: 25px;
        }

        .info-row {
            display: flex;
            align-items: center;
            gap: 25px;
            padding: 22px 25px;
            border-radius: 18px;
            background: rgba(255, 255, 255, 0.03);
            border: 1px solid rgba(255, 255, 255, 0.08);
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            position: relative;
            overflow: hidden;
        }

        .info-row::before {
            content: '';
            position: absolute;
            left: 0;
            top: 0;
            height: 100%;
            width: 5px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            transform: scaleY(0);
            transition: transform 0.4s ease;
        }

        .info-row:hover::before {
            transform: scaleY(1);
        }

        .info-row:hover {
            padding-left: 35px;
            background: rgba(255, 255, 255, 0.08);
            border-color: rgba(102, 126, 234, 0.5);
            transform: translateX(10px);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
        }

        .info-icon-box {
            width: 60px;
            height: 60px;
            border-radius: 18px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.6rem;
            flex-shrink: 0;
            position: relative;
            overflow: hidden;
            transition: all 0.4s ease;
        }

        .info-row:hover .info-icon-box {
            transform: scale(1.15) rotate(10deg);
        }

        .info-icon-box::before {
            content: '';
            position: absolute;
            inset: 0;
            background: linear-gradient(135deg, rgba(255, 255, 255, 0.2) 0%, rgba(255, 255, 255, 0.05) 100%);
        }

        .info-icon-box i {
            position: relative;
            z-index: 1;
            filter: drop-shadow(0 2px 5px rgba(0, 0, 0, 0.3));
        }

        .icon-gradient-1 { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); }
        .icon-gradient-2 { background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%); }
        .icon-gradient-3 { background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%); }
        .icon-gradient-4 { background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%); }
        .icon-gradient-5 { background: linear-gradient(135deg, #fa709a 0%, #fee140 100%); }

        .info-text {
            flex: 1;
            display: flex;
            align-items: baseline;
            gap: 25px;
        }

        .info-label {
            font-size: 0.95rem;
            color: rgba(255, 255, 255, 0.6);
            text-transform: uppercase;
            letter-spacing: 2px;
            font-weight: 700;
            min-width: 200px;
        }

        .info-value {
            font-size: 1.3rem;
            color: #fff;
            font-weight: 600;
            flex: 1;
            text-shadow: 0 2px 5px rgba(0, 0, 0, 0.3);
        }

        /* Medicines */
        .medicines-flow {
            display: flex;
            flex-wrap: wrap;
            gap: 35px;
            margin-top: 30px;
        }

        .medicine-item {
            flex: 1;
            min-width: 340px;
            background: linear-gradient(135deg, rgba(102, 126, 234, 0.12) 0%, rgba(118, 75, 162, 0.12) 100%);
            border: 2px solid rgba(102, 126, 234, 0.4);
            border-radius: 28px;
            padding: 40px;
            position: relative;
            overflow: hidden;
            transition: all 0.5s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        }

        .medicine-item::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(102, 126, 234, 0.15) 0%, transparent 70%);
            transition: all 0.8s ease;
            animation: rotate-gradient 8s linear infinite;
        }

        @keyframes rotate-gradient {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        .medicine-item:hover::before {
            top: -100%;
            right: -100%;
        }

        .medicine-item:hover {
            transform: translateY(-15px) scale(1.03);
            border-color: #667eea;
            box-shadow: 0 25px 70px rgba(102, 126, 234, 0.4);
            background: linear-gradient(135deg, rgba(102, 126, 234, 0.18) 0%, rgba(118, 75, 162, 0.18) 100%);
        }

        .medicine-name-badge {
            display: inline-flex;
            align-items: center;
            gap: 15px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 15px 30px;
            border-radius: 50px;
            font-size: 1.4rem;
            font-weight: 800;
            margin-bottom: 30px;
            box-shadow: 0 12px 35px rgba(102, 126, 234, 0.5);
            position: relative;
            z-index: 1;
            transition: all 0.3s ease;
        }

        .medicine-item:hover .medicine-name-badge {
            transform: scale(1.05);
            box-shadow: 0 15px 45px rgba(102, 126, 234, 0.7);
        }

        .medicine-details-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 18px;
            margin-bottom: 25px;
            position: relative;
            z-index: 1;
        }

        .detail-chip {
            background: rgba(255, 255, 255, 0.1);
            padding: 14px 20px;
            border-radius: 18px;
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 1rem;
            border: 1px solid rgba(255, 255, 255, 0.15);
            transition: all 0.3s ease;
            font-weight: 500;
        }

        .detail-chip:hover {
            background: rgba(255, 255, 255, 0.15);
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.3);
        }

        .detail-chip i {
            color: #667eea;
            font-size: 1.2rem;
        }

        .dosage-timeline {
            display: flex;
            gap: 12px;
            margin: 25px 0;
            flex-wrap: wrap;
            position: relative;
            z-index: 1;
        }

        .dosage-pill {
            background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
            color: #0f0c29;
            padding: 12px 25px;
            border-radius: 25px;
            font-weight: 800;
            font-size: 0.95rem;
            box-shadow: 0 8px 20px rgba(67, 233, 123, 0.4);
            transition: all 0.3s ease;
        }

        .dosage-pill:hover {
            transform: translateY(-5px) scale(1.05);
            box-shadow: 0 12px 30px rgba(67, 233, 123, 0.6);
        }

        .instruction-box {
            background: linear-gradient(135deg, rgba(245, 124, 0, 0.25) 0%, rgba(245, 87, 108, 0.25) 100%);
            border-left: 5px solid #f57c00;
            padding: 20px 25px;
            border-radius: 15px;
            margin-top: 25px;
            position: relative;
            z-index: 1;
            border: 1px solid rgba(245, 124, 0, 0.3);
        }

        .instruction-box i {
            color: #fee140;
            margin-right: 12px;
            font-size: 1.2rem;
            animation: pulse-icon 2s ease-in-out infinite;
        }

        @keyframes pulse-icon {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.6; }
        }

        /* Lab Tests */
        .tests-hexagon-grid {
            display: flex;
            flex-wrap: wrap;
            gap: 35px;
            margin-top: 30px;
        }

        .test-hexagon {
            flex: 1;
            min-width: 320px;
            background: linear-gradient(135deg, rgba(79, 172, 254, 0.12) 0%, rgba(0, 242, 254, 0.12) 100%);
            border: 2px solid rgba(79, 172, 254, 0.5);
            border-radius: 25px;
            padding: 40px;
            position: relative;
            transition: all 0.5s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            clip-path: polygon(0 8%, 100% 0, 100% 92%, 0 100%);
        }

        .test-hexagon::before {
            content: '';
            position: absolute;
            inset: 0;
            background: linear-gradient(135deg, transparent 0%, rgba(79, 172, 254, 0.1) 50%, transparent 100%);
            animation: sweep-bg 3s linear infinite;
        }

        @keyframes sweep-bg {
            0% { transform: translateX(-100%); }
            100% { transform: translateX(100%); }
        }

        .test-hexagon:hover {
            transform: translateX(20px) scale(1.05) rotate(1deg);
            border-color: #4facfe;
            box-shadow: 0 20px 50px rgba(79, 172, 254, 0.5);
            background: linear-gradient(135deg, rgba(79, 172, 254, 0.18) 0%, rgba(0, 242, 254, 0.18) 100%);
        }

        .test-id-display {
            font-size: 2rem;
            font-weight: 900;
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .test-remark-text {
            font-size: 1.1rem;
            color: rgba(255, 255, 255, 0.85);
            margin-bottom: 25px;
            line-height: 1.7;
        }

        .status-indicator {
            display: inline-flex;
            align-items: center;
            gap: 12px;
            padding: 14px 28px;
            border-radius: 28px;
            font-weight: 800;
            font-size: 1rem;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            transition: all 0.3s ease;
        }

        .status-indicator:hover {
            transform: scale(1.05);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.4);
        }

        .status-completed { 
            background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%); 
            color: #0f0c29;
            box-shadow: 0 8px 25px rgba(67, 233, 123, 0.4);
        }
        .status-pending { 
            background: linear-gradient(135deg, #fa709a 0%, #fee140 100%); 
            color: #0f0c29;
            box-shadow: 0 8px 25px rgba(250, 112, 154, 0.4);
        }
        .status-processing { 
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%); 
            color: #0f0c29;
            box-shadow: 0 8px 25px rgba(79, 172, 254, 0.4);
        }

        .view-btn {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 12px 25px;
            border-radius: 25px;
            text-decoration: none;
            font-weight: 700;
            font-size: 1rem;
            margin-top: 20px;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
        }

        .view-btn:hover {
            transform: translateY(-3px) scale(1.05);
            box-shadow: 0 10px 30px rgba(102, 126, 234, 0.5);
            background: linear-gradient(135deg, #764ba2 0%, #667eea 100%);
        }

        /* Action Bar */
        .action-bar {
            position: fixed;
            bottom: 40px;
            right: 40px;
            display: flex;
            flex-direction: column;
            gap: 20px;
            z-index: 1000;
        }

        .floating-btn {
            width: 70px;
            height: 70px;
            border-radius: 50%;
            border: none;
            font-size: 1.6rem;
            color: white;
            cursor: pointer;
            box-shadow: 0 12px 45px rgba(0, 0, 0, 0.5);
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            overflow: hidden;
        }

        .floating-btn::before {
            content: '';
            position: absolute;
            inset: 0;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 50%;
            transform: scale(0);
            transition: transform 0.4s ease;
        }

        .floating-btn:hover::before {
            transform: scale(1);
        }

        .btn-print { 
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            animation: float-btn 3s ease-in-out infinite;
        }
        .btn-download { 
            background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
            animation: float-btn 3s ease-in-out 0.5s infinite;
        }
        .btn-back { 
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            animation: float-btn 3s ease-in-out 1s infinite;
        }

        @keyframes float-btn {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-10px); }
        }

        .floating-btn:hover {
            transform: scale(1.2) rotate(15deg);
            box-shadow: 0 18px 60px rgba(102, 126, 234, 0.7);
        }

        @keyframes fadeInDown {
            from {
                opacity: 0;
                transform: translateY(-60px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes slideInRight {
            from {
                opacity: 0;
                transform: translateX(-60px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        /* Scroll Progress Bar */
        .scroll-progress {
            position: fixed;
            top: 0;
            left: 0;
            width: 0;
            height: 5px;
            background: linear-gradient(90deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
            z-index: 10000;
            transition: width 0.1s ease;
            box-shadow: 0 0 20px rgba(102, 126, 234, 0.8);
        }

        @media (max-width: 1024px) {
            .timeline-container {
                padding-left: 0;
            }
            
            .timeline-line,
            .timeline-marker {
                display: none;
            }

            .medicine-details-grid {
                grid-template-columns: 1fr;
            }

            .info-text {
                flex-direction: column;
                gap: 10px;
            }

            .info-label {
                min-width: auto;
            }
        }

        @media (max-width: 768px) {
            body {
                padding: 40px 20px;
            }

            .hero-header h1 {
                font-size: 2.8rem;
            }

            .hero-subtitle {
                font-size: 1.1rem;
            }

            .content-block {
                padding: 35px 25px;
            }

            .section-title {
                font-size: 1.8rem;
            }

            .medicines-flow,
            .tests-hexagon-grid {
                flex-direction: column;
            }

            .medicine-item,
            .test-hexagon {
                min-width: 100%;
            }

            .action-bar {
                bottom: 20px;
                right: 20px;
            }

            .floating-btn {
                width: 60px;
                height: 60px;
                font-size: 1.3rem;
            }
        }

        @media (max-width: 480px) {
            .hero-header h1 {
                font-size: 2.2rem;
            }

            .medicine-details-grid {
                gap: 12px;
            }

            .dosage-timeline {
                gap: 8px;
            }

            .test-hexagon {
                clip-path: none;
                border-radius: 20px;
            }
        }
    </style>
</head>
<body>
    <!-- Background Particles -->
    <div class="bg-particles">
        <div class="particle"></div>
        <div class="particle"></div>
        <div class="particle"></div>
        <div class="particle"></div>
        <div class="particle"></div>
        <div class="particle"></div>
        <div class="particle"></div>
        <div class="particle"></div>
    </div>

    <!-- Scroll Progress Bar -->
    <div class="scroll-progress" id="scrollProgress"></div>

    <!-- Loading Overlay -->
    <div class="loading-overlay" id="loadingOverlay">
        <div class="loader-medical">
            <div class="loader-ring-outer"></div>
            <div class="loader-ring-inner"></div>
            <i class="fas fa-heartbeat loader-icon-medical"></i>
        </div>
        <div class="loading-text">Loading Medical Report</div>
        <div class="loading-subtext">Preparing patient details...</div>
    </div>

    <div class="container">
        <!-- Hero Header -->
        <div class="hero-header">
            <h1><i class="fas fa-file-medical"></i> Medical Report</h1>
            <p class="hero-subtitle">Complete Follow-up Appointment Details</p>
        </div>

        <!-- Timeline Layout -->
        <div class="timeline-container">
            <div class="timeline-line"></div>

            <!-- Patient Section -->
            <div class="timeline-section">
                <div class="timeline-marker marker-patient">
                    <i class="fas fa-user"></i>
                </div>
                <div class="content-block">
                    <h2 class="section-title">
                        <i class="fas fa-user-circle"></i>
                        Patient Information
                        <div class="title-line"></div>
                    </h2>
                    <div class="info-rows">
                        <div class="info-row">
                            <div class="info-icon-box icon-gradient-1">
                                <i class="fas fa-user-circle"></i>
                            </div>
                            <div class="info-text">
                                <span class="info-label">Full Name</span>
                                <span class="info-value">${patient.fullName}</span>
                            </div>
                        </div>
                        <div class="info-row">
                            <div class="info-icon-box icon-gradient-2">
                                <i class="fas fa-phone-alt"></i>
                            </div>
                            <div class="info-text">
                                <span class="info-label">Contact</span>
                                <span class="info-value">${patient.phone}</span>
                            </div>
                        </div>
                        <div class="info-row">
                            <div class="info-icon-box icon-gradient-3">
                                <i class="fas fa-envelope"></i>
                            </div>
                            <div class="info-text">
                                <span class="info-label">Email</span>
                                <span class="info-value">${patient.email}</span>
                            </div>
                        </div>
                        <div class="info-row">
                            <div class="info-icon-box icon-gradient-4">
                                <i class="fas fa-birthday-cake"></i>
                            </div>
                            <div class="info-text">
                                <span class="info-label">Age</span>
                                <span class="info-value">${patient.age} years</span>
                            </div>
                        </div>
                        <div class="info-row">
                            <div class="info-icon-box icon-gradient-5">
                                <i class="fas fa-venus-mars"></i>
                            </div>
                            <div class="info-text">
                                <span class="info-label">Gender</span>
                                <span class="info-value">${patient.gender}</span>
                            </div>
                        </div>
                        <div class="info-row">
                            <div class="info-icon-box icon-gradient-1">
                                <i class="fas fa-tint"></i>
                            </div>
                            <div class="info-text">
                                <span class="info-label">Blood Group</span>
                                <span class="info-value">${patient.bloodGroup}</span>
                            </div>
                        </div>
                        <div class="info-row">
                            <div class="info-icon-box icon-gradient-2">
                                <i class="fas fa-map-marker-alt"></i>
                            </div>
                            <div class="info-text">
                                <span class="info-label">Address</span>
                                <span class="info-value">${patient.address}</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Doctor Section -->
            <div class="timeline-section">
                <div class="timeline-marker marker-doctor">
                    <i class="fas fa-user-md"></i>
                </div>
                <div class="content-block">
                    <h2 class="section-title">
                        <i class="fas fa-stethoscope"></i>
                        Consulting Doctor
                        <div class="title-line"></div>
                    </h2>
                    <div class="info-rows">
                        <div class="info-row">
                            <div class="info-icon-box icon-gradient-2">
                                <i class="fas fa-stethoscope"></i>
                            </div>
                            <div class="info-text">
                                <span class="info-label">Doctor Name</span>
                                <span class="info-value">Dr. ${doctor.fullName}</span>
                            </div>
                        </div>
                        <div class="info-row">
                            <div class="info-icon-box icon-gradient-3">
                                <i class="fas fa-hospital"></i>
                            </div>
                            <div class="info-text">
                                <span class="info-label">Specialization</span>
                                <span class="info-value">${doctor.specialization}</span>
                            </div>
                        </div>
                        <div class="info-row">
                            <div class="info-icon-box icon-gradient-4">
                                <i class="fas fa-graduation-cap"></i>
                            </div>
                            <div class="info-text">
                                <span class="info-label">Qualification</span>
                                <span class="info-value">${doctor.qualification}</span>
                            </div>
                        </div>
                        <div class="info-row">
                            <div class="info-icon-box icon-gradient-5">
                                <i class="fas fa-rupee-sign"></i>
                            </div>
                            <div class="info-text">
                                <span class="info-label">Consultation Fee</span>
                                <span class="info-value">₹${doctor.consultationFee}</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Appointment Section -->
            <div class="timeline-section">
                <div class="timeline-marker marker-appointment">
                    <i class="fas fa-calendar-check"></i>
                </div>
                <div class="content-block">
                    <h2 class="section-title">
                        <i class="fas fa-calendar-alt"></i>
                        Appointment Details
                        <div class="title-line"></div>
                    </h2>
                    <div class="info-rows">
                        <div class="info-row">
                            <div class="info-icon-box icon-gradient-3">
                                <i class="fas fa-calendar-day"></i>
                            </div>
                            <div class="info-text">
                                <span class="info-label">Visit Date</span>
                                <span class="info-value">${appointment.visitDate}</span>
                            </div>
                        </div>
                        <div class="info-row">
                            <div class="info-icon-box icon-gradient-4">
                                <i class="fas fa-clock"></i>
                            </div>
                            <div class="info-text">
                                <span class="info-label">Visit Time</span>
                                <span class="info-value">${appointment.visitTime}</span>
                            </div>
                        </div>
                        <div class="info-row">
                            <div class="info-icon-box icon-gradient-5">
                                <i class="fas fa-notes-medical"></i>
                            </div>
                            <div class="info-text">
                                <span class="info-label">Diagnosis Notes</span>
                                <span class="info-value">${appointment.diagnosisNotes}</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Medicines Section -->
            <div class="timeline-section">
                <div class="timeline-marker marker-medicines">
                    <i class="fas fa-pills"></i>
                </div>
                <div class="content-block">
                    <h2 class="section-title">
                        <i class="fas fa-prescription-bottle-alt"></i>
                        Prescribed Medicines
                        <div class="title-line"></div>
                    </h2>
                    <div class="medicines-flow">
                        <c:forEach var="prescription" items="${prescriptions}">
                            <div class="medicine-item">
                                <div class="medicine-name-badge">
                                    <i class="fas fa-capsules"></i>
                                    ${prescription.medicine.name}
                                </div>
                                <div class="medicine-details-grid">
                                    <div class="detail-chip">
                                        <i class="fas fa-flask"></i>
                                        <span>${prescription.quantityPerDose} per dose</span>
                                    </div>
                                    <div class="detail-chip">
                                        <i class="fas fa-calendar"></i>
                                        <span>${prescription.days} days</span>
                                    </div>
                                    <div class="detail-chip">
                                        <i class="fas fa-rupee-sign"></i>
                                        <span>₹${prescription.unitPrice} / unit</span>
                                    </div>
                                    <div class="detail-chip">
                                        <i class="fas fa-calculator"></i>
                                        <span>Total: ₹${prescription.unitPrice * prescription.quantityPerDose}</span>
                                    </div>
                                </div>
                                <div class="dosage-timeline">
                                    <c:forEach var="d" items="${prescription.dosage}">
                                        <span class="dosage-pill">${d}</span>
                                    </c:forEach>
                                </div>
                                <div class="instruction-box">
                                    <i class="fas fa-info-circle"></i>
                                    <strong>Instructions:</strong> ${prescription.instructions}
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </div>

            <!-- Lab Tests Section -->
            <div class="timeline-section">
                <div class="timeline-marker marker-tests">
                    <i class="fas fa-flask"></i>
                </div>
                <div class="content-block">
                    <h2 class="section-title">
                        <i class="fas fa-vials"></i>
                        Requested Lab Tests
                        <div class="title-line"></div>
                    </h2>
                    <div class="tests-hexagon-grid">
                        <c:forEach var="test" items="${tests}">
                            <div class="test-hexagon">
                                <div class="test-id-display">
                                    <i class="fas fa-vial"></i>
                                    Test #${test.testIds}
                                </div>
                                <div class="test-remark-text">
                                    <i class="fas fa-comment-medical"></i>
                                    ${test.statusRemark}
                                </div>
                                <span class="status-indicator status-${fn:toLowerCase(test.status)}">
                                    <i class="fas fa-check-circle"></i>
                                    ${test.status}
                                </span>
                                <a href="viewFollowupResultdoctor?labRequestId=${test.followuplabRequestId}" 
                                   class="view-btn"
                                   onclick="showLoading()">
                                    <i class="fas fa-eye"></i>
                                    <span>View Details</span>
                                </a>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Floating Action Buttons -->
    <div class="action-bar">
        <button class="floating-btn btn-back" onclick="window.history.back()" title="Go Back">
            <i class="fas fa-arrow-left"></i>
        </button>
        <button class="floating-btn btn-print" onclick="window.print()" title="Print">
            <i class="fas fa-print"></i>
        </button>
        <button class="floating-btn btn-download" onclick="alert('Download PDF')" title="Download">
            <i class="fas fa-download"></i>
        </button>
    </div>

    <script>
        // Loading Animation
        window.addEventListener('load', function() {
            setTimeout(function() {
                document.getElementById('loadingOverlay').classList.add('hidden');
            }, 1800);
        });

        function showLoading() {
            document.getElementById('loadingOverlay').classList.remove('hidden');
        }

        // Scroll Progress Bar
        window.addEventListener('scroll', function() {
            const scrollProgress = document.getElementById('scrollProgress');
            const scrollTop = document.documentElement.scrollTop || document.body.scrollTop;
            const scrollHeight = document.documentElement.scrollHeight - document.documentElement.clientHeight;
            const scrollPercentage = (scrollTop / scrollHeight) * 100;
            scrollProgress.style.width = scrollPercentage + '%';
        });

        // Animate sections on scroll
        const observerOptions = {
            threshold: 0.1,
            rootMargin: '0px 0px -100px 0px'
        };

        const observer = new IntersectionObserver(function(entries) {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.style.opacity = '1';
                    entry.target.style.transform = 'translateX(0)';
                }
            });
        }, observerOptions);

        document.querySelectorAll('.timeline-section').forEach(section => {
            section.style.opacity = '0';
            section.style.transform = 'translateX(-60px)';
            section.style.transition = 'opacity 0.8s ease, transform 0.8s ease';
            observer.observe(section);
        });
    </script>
</body>
</html>