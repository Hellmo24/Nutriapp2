<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
    <title>Seguimiento Nutricional</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --bg-color: #000000;
            --card-bg: #1a1a1a;
            --primary-color: #a29bfe;
            --secondary-color: #74b9ff;
            --accent-color: #fd79a8;
            --text-color: #ffffff;
            --success-color: #55efc4;
            --warning-color: #ffeaa7;
            --danger-color: #ff7675;
            --button-radius: 20px;
            --card-radius: 15px;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
        }

        body {
            background-color: var(--bg-color);
            color: var(--text-color);
            min-height: 100vh;
            padding-bottom: 70px;
        }

        .container {
            max-width: 100%;
            padding: 15px;
        }

        header {
            text-align: center;
            padding: 20px 0;
            background-color: var(--primary-color);
            border-radius: var(--card-radius);
            margin-bottom: 20px;
            box-shadow: 0 4px 15px rgba(162, 155, 254, 0.3);
        }

        h1 {
            font-size: 24px;
            font-weight: 600;
            margin-bottom: 5px;
        }

        .date {
            font-size: 14px;
            opacity: 0.9;
        }

        .progress-section {
            background: var(--card-bg);
            border-radius: var(--card-radius);
            padding: 15px;
            margin-bottom: 20px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
        }

        .progress-title {
            font-size: 18px;
            margin-bottom: 15px;
            color: var(--secondary-color);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .progress-bar-container {
            height: 20px;
            background-color: rgba(255, 255, 255, 0.1);
            border-radius: 10px;
            overflow: hidden;
            margin-bottom: 10px;
        }

        .progress-bar {
            height: 100%;
            background-color: var(--accent-color);
            border-radius: 10px;
            transition: width 0.5s ease;
        }

        .progress-text {
            font-size: 14px;
            text-align: right;
        }

        .food-groups {
            display: grid;
            gap: 15px;
        }

        .food-group-card {
            background: var(--card-bg);
            border-radius: var(--card-radius);
            padding: 15px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
            transition: transform 0.2s ease;
            border-left: 4px solid;
        }

        .food-group-card:hover {
            transform: translateY(-3px);
        }

        .food-group-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 10px;
        }

        .food-group-title {
            font-size: 18px;
            font-weight: 600;
            color: var(--text-color);
        }

        .food-group-icon {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
        }

        .food-group-controls {
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .counter-section {
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .counter-controls {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .counter {
            font-size: 20px;
            font-weight: 600;
            min-width: 40px;
            text-align: center;
        }

        .goal-controls {
            display: flex;
            align-items: center;
            justify-content: space-between;
            background: rgba(255, 255, 255, 0.05);
            padding: 8px;
            border-radius: 10px;
        }

        .goal-label {
            font-size: 14px;
            color: rgba(255, 255, 255, 0.7);
        }

        .goal-input-container {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .goal-input {
            width: 45px;
            padding: 4px 8px;
            border-radius: 6px;
            border: 1px solid rgba(255, 255, 255, 0.2);
            background: rgba(255, 255, 255, 0.1);
            color: white;
            text-align: center;
            font-size: 14px;
        }

        .btn-goal {
            width: 24px;
            height: 24px;
            border-radius: 50%;
            padding: 0;
            font-size: 10px;
        }

        .btn {
            background-color: var(--primary-color);
            color: white;
            border: none;
            border-radius: var(--button-radius);
            padding: 8px 15px;
            font-size: 14px;
            cursor: pointer;
            transition: all 0.2s ease;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .btn:hover {
            transform: scale(1.05);
            box-shadow: 0 4px 8px rgba(162, 155, 254, 0.4);
        }

        .btn:active {
            transform: scale(0.98);
        }

        .btn-icon {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            padding: 0;
        }

        .btn-view {
            background-color: var(--accent-color);
        }

        .btn-reset {
            background-color: var(--danger-color);
            padding: 12px 20px;
            font-size: 16px;
            font-weight: 600;
            margin: 20px 0;
            width: 100%;
            box-shadow: 0 4px 15px rgba(255, 118, 117, 0.3);
        }

        .btn-reset:hover {
            box-shadow: 0 6px 20px rgba(255, 118, 117, 0.5);
        }

        .legumes-note {
            font-size: 14px;
            color: var(--warning-color);
            margin-top: 10px;
            padding: 8px;
            background-color: rgba(255, 234, 167, 0.1);
            border-radius: 8px;
        }

        .food-list {
            background: var(--card-bg);
            border-radius: var(--card-radius);
            padding: 15px;
            margin-bottom: 20px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
        }

        .food-list-header {
            display: flex;
            align-items: center;
            margin-bottom: 15px;
            gap: 10px;
        }

        .back-btn {
            background: transparent;
            color: var(--secondary-color);
            border: none;
            font-size: 20px;
            cursor: pointer;
        }

        .food-list-title {
            font-size: 20px;
            font-weight: 600;
            color: var(--secondary-color);
        }

        .food-item {
            padding: 12px 0;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .food-item:last-child {
            border-bottom: none;
        }

        .food-name {
            font-size: 16px;
            font-weight: 500;
            margin-bottom: 5px;
        }

        .food-details {
            display: flex;
            justify-content: space-between;
            font-size: 14px;
            color: rgba(255, 255, 255, 0.7);
        }

        .bottom-nav {
            position: fixed;
            bottom: 0;
            left: 0;
            right: 0;
            background: var(--card-bg);
            display: flex;
            justify-content: space-around;
            padding: 10px 0;
            box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.2);
            z-index: 100;
        }

        .nav-item {
            display: flex;
            flex-direction: column;
            align-items: center;
            color: rgba(255, 255, 255, 0.7);
            font-size: 12px;
            cursor: pointer;
            transition: color 0.2s ease;
        }

        .nav-item.active {
            color: var(--secondary-color);
        }

        .nav-item.reset-nav {
            color: var(--danger-color);
        }

        .nav-item.reset-nav.active {
            color: var(--danger-color);
        }

        .nav-icon {
            font-size: 20px;
            margin-bottom: 5px;
        }

        .hidden {
            display: none !important;
        }

        .notification {
            position: fixed;
            top: 20px;
            left: 50%;
            transform: translateX(-50%);
            background: var(--success-color);
            color: var(--bg-color);
            padding: 10px 20px;
            border-radius: var(--button-radius);
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.3);
            z-index: 1000;
            opacity: 0;
            transition: opacity 0.3s ease;
            font-weight: 500;
        }

        .notification.show {
            opacity: 1;
        }

        .notification.danger {
            background: var(--danger-color);
            color: white;
        }

        .reset-dialog {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.8);
            display: flex;
            align-items: center;
            justify-content: center;
            z-index: 2000;
            opacity: 0;
            visibility: hidden;
            transition: all 0.3s ease;
        }

        .reset-dialog.show {
            opacity: 1;
            visibility: visible;
        }

        .dialog-content {
            background: var(--card-bg);
            border-radius: var(--card-radius);
            padding: 25px;
            max-width: 320px;
            width: 90%;
            text-align: center;
            transform: scale(0.8);
            transition: transform 0.3s ease;
        }

        .reset-dialog.show .dialog-content {
            transform: scale(1);
        }

        .dialog-title {
            font-size: 20px;
            font-weight: 600;
            margin-bottom: 15px;
            color: var(--danger-color);
        }

        .dialog-text {
            font-size: 16px;
            margin-bottom: 20px;
            color: rgba(255, 255, 255, 0.9);
        }

        .dialog-buttons {
            display: flex;
            gap: 10px;
        }

        .dialog-btn {
            flex: 1;
            padding: 12px;
            border: none;
            border-radius: var(--button-radius);
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .dialog-btn-cancel {
            background: rgba(255, 255, 255, 0.2);
            color: white;
        }

        .dialog-btn-confirm {
            background-color: var(--danger-color);
            color: white;
        }

        .dialog-btn:hover {
            transform: scale(1.05);
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <h1>Seguimiento Nutricional</h1>
            <div class="date" id="currentDate"></div>
        </header>

        <div class="progress-section">
            <div class="progress-title">
                <span>Progreso Diario</span>
            </div>
            <div class="progress-bar-container">
                <div class="progress-bar" id="progressBar"></div>
            </div>
            <div class="progress-text" id="progressText">0% completado</div>
        </div>

        <button class="btn btn-reset" id="resetDayBtn">
            <i class="fas fa-sync-alt"></i> Reiniciar Día
        </button>

        <div class="food-groups" id="foodGroups"></div>
    </div>

    <div id="foodList" class="food-list hidden">
        <div class="food-list-header">
            <button class="back-btn" id="backBtn">
                <i class="fas fa-arrow-left"></i>
            </button>
            <div class="food-list-title" id="foodListTitle"></div>
        </div>
        <div id="foodListContent"></div>
    </div>

    <div class="bottom-nav">
        <div class="nav-item active" data-page="home">
            <i class="fas fa-home nav-icon"></i>
            <span>Inicio</span>
        </div>
        <div class="nav-item reset-nav" data-page="reset">
            <i class="fas fa-sync-alt nav-icon"></i>
            <span>Reiniciar</span>
        </div>
    </div>

    <div class="notification" id="notification"></div>

    <div class="reset-dialog" id="resetDialog">
        <div class="dialog-content">
            <div class="dialog-title">
                <i class="fas fa-exclamation-triangle"></i> Reiniciar Día
            </div>
            <div class="dialog-text">
                ¿Estás seguro de que deseas reiniciar todo el consumo del día? Esta acción no se puede deshacer.
            </div>
            <div class="dialog-buttons">
                <button class="dialog-btn dialog-btn-cancel" id="cancelReset">
                    Cancelar
                </button>
                <button class="dialog-btn dialog-btn-confirm" id="confirmReset">
                    Reiniciar
                </button>
            </div>
        </div>
    </div>

    <script>
        // Datos de alimentos del documento
        const foodData = {
            "Carbohidrato": [
                { name: "Arepa", portion: "1 arepa mediana", weight: "50" },
                { name: "Arroz blanco e integral crudo", portion: "0,25 taza", weight: "30" },
                { name: "Arroz blanco e integral cocido", portion: "0,75 taza", weight: "150" },
                { name: "Avena", portion: "0,25 taza", weight: "40" },
                { name: "Cabritas / palomitas de maíz", portion: "0,5 taza", weight: "35" },
                { name: "Camote crudo", portion: "1 unidad mediana", weight: "150" },
                { name: "Cereales de todo tipo y marcas", portion: "0,75 taza", weight: "40" },
                { name: "Chuño", portion: "4 cdas o 0,25 taza", weight: "40" },
                { name: "Choclo cocido", portion: "1 taza", weight: "160" },
                { name: "Chuchoca", portion: "3 cdas o 0,25 taza", weight: "40" },
                { name: "Cuscús crudo", portion: "0,25 taza", weight: "40" },
                { name: "Cuscús cocido", portion: "0,75 taza", weight: "100" },
                { name: "Fideos crudos", portion: "0,5 taza", weight: "40" },
                { name: "Fideos / tallarines cocidos", portion: "0,75 taza", weight: "100" },
                { name: "Galletas de arroz", portion: "4 unidades", weight: "*" },
                { name: "Cracker", portion: "7 galletas", weight: "*" },
                { name: "Galletas integrales", portion: "7 unidades", weight: "*" },
                { name: "Muesli / Granola", portion: "4 cdas o 0,5 taza", weight: "40" },
                { name: "Harina de trigo / centeno / avena", portion: "2 cdas colmadas", weight: "35" },
                { name: "Manjar en línea", portion: "2 cdas", weight: "60" },
                { name: "Maicena", portion: "3 cdas o 0,25 taza", weight: "40" },
                { name: "Mote", portion: "0,75 taza", weight: "120" },
                { name: "Pan de molde integral o blanco", portion: "2 rebanadas", weight: "50" },
                { name: "Pan hallulla", portion: "0,5 unidad", weight: "50" },
                { name: "Pan marraqueta", portion: "0,5 unidad o 1 diente", weight: "50" },
                { name: "Papa cocida", portion: "1 unidad mediana", weight: "150" },
                { name: "Quinoa cruda", portion: "0,25 taza", weight: "40" },
                { name: "Quinoa cocida", portion: "0,75 taza", weight: "120" },
                { name: "Sémola", portion: "2 cdas", weight: "40" },
                { name: "Tortillas mexicanas", portion: "2 unidades", weight: "60" },
                { name: "Tortilla mexicana grande o XL", portion: "1 unidad", weight: "90" },
                { name: "Yuca", portion: "1 unidad mediana o 0,5 taza", weight: "120" }
            ],
            "Proteína": [
                { name: "Carne de soya cruda", portion: "3 cucharadas", weight: "30" },
                { name: "Seitán (gluten)", portion: "1 trozo (palma de la mano)", weight: "50" },
                { name: "Tempeh", portion: "1 trozo (palma de la mano)", weight: "30" },
                { name: "Tofu", portion: "1 trozo del porte de una caja de fósforos", weight: "60" },
                { name: "Atún en agua", portion: "0,5 lata", weight: "60" },
                { name: "Almejas", portion: "7 unidades", weight: "100" },
                { name: "Camarón", portion: "10 unidades", weight: "60" },
                { name: "Carne de vacuno cocida (sin grasa)", portion: "1 trozo (palma de la mano)", weight: "50" },
                { name: "Carne molida cruda", portion: "2 cucharadas", weight: "50" },
                { name: "Choritos", portion: "8 unidades", weight: "60" },
                { name: "Choritos en agua (lata)", portion: "1 lata", weight: "100" },
                { name: "Filete cocido", portion: "1 trozo (palma de la mano)", weight: "100" },
                { name: "Claras de huevo", portion: "3 claras", weight: "100" },
                { name: "Guatitas", portion: "0,75 taza", weight: "60" },
                { name: "Huevo entero mediano", portion: "1 0,5 unidad", weight: "*" },
                { name: "Huevo entero grande", portion: "1 unidad regular", weight: "*" },
                { name: "Jamón de pavo", portion: "2 tajadas (porte palma de la mano)", weight: "50" },
                { name: "Jurel en agua", portion: "1/3 taza", weight: "60" },
                { name: "Jaiba", portion: "3 cucharadas", weight: "60" },
                { name: "Lomo liso cocido", portion: "1 trozo (palma de la mano)", weight: "50" },
                { name: "Locos", portion: "1 unidad regular", weight: "60" },
                { name: "Merluza cocida", portion: "1 trozo (palma de la mano)", weight: "60" },
                { name: "Scoop de proteína", portion: "0,5 scoop", weight: "15" },
                { name: "Pollo / pavo cocido", portion: "1 trozo (palma de la mano)", weight: "50" },
                { name: "Reineta cocida", portion: "1 trozo (palma de la mano)", weight: "60" },
                { name: "Salmón", portion: "1 trozo (porte palma de la mano)", weight: "60" }
            ],
            "Grasa": [
                { name: "Aceite de canola", portion: "1 cucharadita", weight: "5" },
                { name: "Aceite de coco", portion: "1 cucharadita rasa", weight: "5" },
                { name: "Aceite de maíz", portion: "1 cucharadita", weight: "5" },
                { name: "Aceite de maravilla", portion: "1 cucharadita", weight: "5" },
                { name: "Aceite de oliva", portion: "1 cucharadita", weight: "5" },
                { name: "Aceite de soya", portion: "1 cucharadita", weight: "5" },
                { name: "Aceite de pepita de uva", portion: "1 cucharadita", weight: "5" },
                { name: "Aceitunas sin cuesco", portion: "7 unidades", weight: "30" },
                { name: "Chía / Amapola", portion: "1 cucharada", weight: "12" },
                { name: "Almendras", portion: "6 unidades", weight: "9" },
                { name: "Avellanas chilenas", portion: "7 unidades", weight: "9" },
                { name: "Avellanas europeas", portion: "6 unidades", weight: "9" },
                { name: "Cacao en polvo", portion: "1 cucharadita rasa", weight: "6" },
                { name: "Castaña de cajú", portion: "3 unidades", weight: "7" },
                { name: "Chocolate alto en cacao", portion: "1 cuadrito", weight: "8–10" },
                { name: "Coco", portion: "1 cucharada rasa", weight: "7" },
                { name: "Crema de maní", portion: "1 cucharadita de té rasa", weight: "8" },
                { name: "Harina de almendra", portion: "1 cucharada", weight: "10" },
                { name: "Linaza", portion: "1 cucharada", weight: "12" },
                { name: "Mantequilla", portion: "1 cucharadita", weight: "6" },
                { name: "Maní", portion: "8 unidades", weight: "8" },
                { name: "Mayonesa light", portion: "1 cucharadita rasa", weight: "7" },
                { name: "Nuez", portion: "3 mariposas", weight: "7" },
                { name: "Palta", portion: "1 cucharada colmada o 0,25 de palta", weight: "30" },
                { name: "Pistacho", portion: "10 unidades", weight: "8" },
                { name: "Semilla de zapallo", portion: "3 cucharadas", weight: "8" }
            ],
            "Verdura libre": [
                { name: "Acelga", portion: "1 taza", weight: "*" },
                { name: "Achicoria", portion: "1 taza", weight: "50" },
                { name: "Albahaca", portion: "2 0,5 cucharadas", weight: "*" },
                { name: "Apio", portion: "1 taza", weight: "*" },
                { name: "Espinaca", portion: "0,5 taza", weight: "*" },
                { name: "Lechuga", portion: "1 taza", weight: "*" },
                { name: "Pepino", portion: "1 taza", weight: "*" },
                { name: "Pimentón rojo", portion: "1 taza", weight: "*" },
                { name: "Pimentón verde", portion: "1 taza", weight: "*" },
                { name: "Repollo", portion: "1 taza", weight: "*" },
                { name: "Rúcula", portion: "1 taza", weight: "50" },
                { name: "Zapallo italiano cocido", portion: "1 taza", weight: "150" },
                { name: "Zapallo italiano crudo", portion: "1 taza", weight: "100" }
            ],
            "Verdura general": [
                { name: "Alcachofa regular", portion: "1 unidad", weight: "*" },
                { name: "Berenjena", portion: "1 taza", weight: "100" },
                { name: "Betarraga", portion: "1 taza", weight: "130" },
                { name: "Brócoli", portion: "1 taza", weight: "100" },
                { name: "Cebolla", portion: "0,75 taza", weight: "60" },
                { name: "Cebollín", portion: "1 taza", weight: "100" },
                { name: "Champiñones", portion: "1 0,5 taza", weight: "100" },
                { name: "Cochayuyo", portion: "1 taza", weight: "80" },
                { name: "Coliflor", portion: "1 taza", weight: "100" },
                { name: "Espárrago", portion: "3 unidades", weight: "100" },
                { name: "Palmitos", portion: "1 taza", weight: "90" },
                { name: "Pickles", portion: "3 unidades", weight: "120" },
                { name: "Porotos verdes cocidos", portion: "0,75 taza", weight: "70" },
                { name: "Tomate", portion: "1 unidad", weight: "120" },
                { name: "Zanahoria (cruda o cocida)", portion: "1 taza – 0,5 taza", weight: "50" },
                { name: "Zapallo", portion: "0,5 taza", weight: "70" }
            ],
            "Fruta": [
                { name: "Arándano", portion: "0,5 taza", weight: "120" },
                { name: "Cereza", portion: "1 taza", weight: "100" },
                { name: "Chirimoya", portion: "1 unidad pequeña", weight: "90" },
                { name: "Ciruela", portion: "3 unidades", weight: "110" },
                { name: "Clementina", portion: "2 unidades", weight: "130" },
                { name: "Dátiles", portion: "2–3 unidades", weight: "40" },
                { name: "Durazno", portion: "1 unidad grande", weight: "*" },
                { name: "Frutilla", portion: "1 taza", weight: "200" },
                { name: "Kiwi", portion: "2 unidades pequeñas", weight: "100" },
                { name: "Manzana", portion: "1 unidad pequeña", weight: "100" },
                { name: "Melón", portion: "1 taza", weight: "180" },
                { name: "Naranja", portion: "1 unidad regular", weight: "150" },
                { name: "Pera", portion: "0,5 unidad", weight: "100" },
                { name: "Piña", portion: "0,75 taza", weight: "120" },
                { name: "Plátano", portion: "0,5 unidad", weight: "60" },
                { name: "Sandía", portion: "1 taza", weight: "350" },
                { name: "Uva", portion: "10 unidades", weight: "90" },
                { name: "Pomelo", portion: "1 taza", weight: "150" }
            ],
            "Lácteo": [
                { name: "Bebidas vegetales", portion: "1 taza", weight: "200" },
                { name: "Flan vivo", portion: "1 porción", weight: "50" },
                { name: "Leche descremada", portion: "1 taza", weight: "200" },
                { name: "Leche semidescremada", portion: "1 taza", weight: "200" },
                { name: "Scoop de proteína", portion: "0,5 scoop", weight: "15" },
                { name: "Quesillo (0% grasa)", portion: "1 rodel de 4 cm", weight: "90" },
                { name: "Queso amarillo (lamina)", portion: "1 lámina", weight: "30" },
                { name: "Yogurt protein", portion: "1 unidad", weight: "125" },
                { name: "Yogurt vegetal", portion: "1 unidad", weight: "125" },
                { name: "Crema de leche", portion: "2 cucharadas", weight: "25" },
                { name: "Queso Ricota light", portion: "3 cucharadas", weight: "60" }
            ],
            "Legumbres": [
                { name: "Arvejas", portion: "1 0,5 taza", weight: "160" },
                { name: "Garbanzo cocido", portion: "0,75 taza", weight: "130" },
                { name: "Garbanzo crudo", portion: "4 cucharadas", weight: "50" },
                { name: "Habas", portion: "1 0,5 taza", weight: "160" },
                { name: "Lenteja cocida", portion: "0,75 taza", weight: "140" },
                { name: "Lenteja cruda", portion: "4 cucharadas", weight: "50" },
                { name: "Poroto crudo", portion: "4 cucharadas", weight: "50" },
                { name: "Poroto cocido", portion: "0,75 taza", weight: "130" }
            ],
            "Libre Uso": [
                { name: "Aliños / Especias", portion: "*", weight: "*" },
                { name: "Bebidas zero / light", portion: "2–3 vasos por día", weight: "*" },
                { name: "Café", portion: "2–3 tazas por día", weight: "*" },
                { name: "Endulzantes", portion: "*", weight: "*" },
                { name: "Jalea marca Vivo", portion: "*", weight: "*" },
                { name: "Jugo 0 azúcar (Vivo, Livean, etc.)", portion: "*", weight: "*" },
                { name: "Ketchup", portion: "Dosis moderada", weight: "*" },
                { name: "Mate", portion: "2–3 tazas por día", weight: "*" },
                { name: "Mostaza", portion: "Baja cantidad", weight: "*" },
                { name: "Sopas (sin crema)", portion: "*", weight: "*" },
                { name: "Salsas 0 kcal", portion: "Dosis moderada", weight: "*" },
                { name: "Té verde", portion: "3–4 tazas por día", weight: "*" },
                { name: "Syrup FREE", portion: "Libre / dosis moderada", weight: "*" }
            ]
        };

        // Colores de alto contraste para cada grupo de alimentos
        const groupColors = {
            "Carbohidrato": "#9370DB", // Púrpura medio
            "Proteína": "#00CED1", // Verde azulado oscuro
            "Grasa": "#FF7F50", // Coral
            "Verdura libre": "#32CD32", // Verde lima
            "Verdura general": "#228B22", // Verde bosque
            "Fruta": "#FF1493", // Rosa profundo
            "Lácteo": "#00BFFF", // Azul cielo profundo
            "Legumbres": "#FFD700", // Dorado
            "Libre Uso": "#FF4500" // Naranja rojizo
        };

        // Estado de la aplicación
        let appState = {
            currentView: 'home',
            currentFoodGroup: null,
            dailyGoals: {
                "Carbohidrato": 5,
                "Proteína": 4,
                "Grasa": 3,
                "Verdura libre": 3,
                "Verdura general": 2,
                "Fruta": 3,
                "Lácteo": 2,
                "Legumbres": 0,
                "Libre Uso": 0
            },
            consumed: {
                "Carbohidrato": 0,
                "Proteína": 0,
                "Grasa": 0,
                "Verdura libre": 0,
                "Verdura general": 0,
                "Fruta": 0,
                "Lácteo": 0,
                "Legumbres": 0,
                "Libre Uso": 0
            },
            lastResetDate: new Date().toDateString()
        };

        // Cargar estado desde localStorage
        function loadState() {
            const savedState = localStorage.getItem('nutritionAppState');
            if (savedState) {
                const parsedState = JSON.parse(savedState);
                
                // Verificar si es un nuevo día
                const today = new Date().toDateString();
                if (parsedState.lastResetDate !== today) {
                    // Es un nuevo día, resetear consumos
                    appState.consumed = {
                        "Carbohidrato": 0,
                        "Proteína": 0,
                        "Grasa": 0,
                        "Verdura libre": 0,
                        "Verdura general": 0,
                        "Fruta": 0,
                        "Lácteo": 0,
                        "Legumbres": 0,
                        "Libre Uso": 0
                    };
                    appState.lastResetDate = today;
                    saveState();
                } else {
                    // Mismo día, cargar consumos
                    appState.consumed = parsedState.consumed;
                }
                
                // Cargar metas personalizadas si existen
                if (parsedState.dailyGoals) {
                    appState.dailyGoals = parsedState.dailyGoals;
                }
            }
        }

        // Guardar estado en localStorage
        function saveState() {
            localStorage.setItem('nutritionAppState', JSON.stringify(appState));
        }

        // Mostrar notificación
        function showNotification(message, duration = 2000, type = 'success') {
            const notification = document.getElementById('notification');
            notification.textContent = message;
            notification.className = 'notification show';
            if (type === 'danger') {
                notification.classList.add('danger');
            }
            
            setTimeout(() => {
                notification.classList.remove('show');
            }, duration);
        }

        // Actualizar fecha actual
        function updateDate() {
            const dateElement = document.getElementById('currentDate');
            const today = new Date();
            const options = { weekday: 'long', year: 'numeric', month: 'long', day: 'numeric' };
            dateElement.textContent = today.toLocaleDateString('es-ES', options);
        }

        // Actualizar barra de progreso
        function updateProgressBar() {
            const totalGoals = Object.values(appState.dailyGoals).reduce((sum, goal) => sum + goal, 0);
            const totalConsumed = Object.values(appState.consumed).reduce((sum, consumed) => sum + consumed, 0);
            
            let percentage = 0;
            if (totalGoals > 0) {
                percentage = Math.min(100, Math.round((totalConsumed / totalGoals) * 100));
            }
            
            const progressBar = document.getElementById('progressBar');
            const progressText = document.getElementById('progressText');
            
            progressBar.style.width = `${percentage}%`;
            progressText.textContent = `${percentage}% completado`;
        }

        // Renderizar grupos de alimentos
        function renderFoodGroups() {
            const foodGroupsContainer = document.getElementById('foodGroups');
            foodGroupsContainer.innerHTML = '';
            
            const foodGroups = Object.keys(foodData);
            
            foodGroups.forEach(group => {
                const goal = appState.dailyGoals[group];
                const consumed = appState.consumed[group];
                const groupColor = groupColors[group];
                
                const groupCard = document.createElement('div');
                groupCard.className = 'food-group-card';
                groupCard.style.borderLeftColor = groupColor;
                
                // Determinar color según progreso
                let progressColor = '';
                if (consumed < goal) {
                    progressColor = groupColor;
                } else if (consumed === goal) {
                    progressColor = '#55efc4';
                } else {
                    progressColor = '#ffeaa7';
                }
                
                // Determinar ícono según grupo
                let icon = '';
                switch(group) {
                    case 'Carbohidrato':
                        icon = 'fa-bread-slice';
                        break;
                    case 'Proteína':
                        icon = 'fa-drumstick-bite';
                        break;
                    case 'Grasa':
                        icon = 'fa-oil-can';
                        break;
                    case 'Verdura libre':
                    case 'Verdura general':
                        icon = 'fa-carrot';
                        break;
                    case 'Fruta':
                        icon = 'fa-apple-alt';
                        break;
                    case 'Lácteo':
                        icon = 'fa-cheese';
                        break;
                    case 'Legumbres':
                        icon = 'fa-seedling';
                        break;
                    case 'Libre Uso':
                        icon = 'fa-pepper-hot';
                        break;
                    default:
                        icon = 'fa-utensils';
                }
                
                // Para legumbres y libre uso, no mostrar contadores ni metas
                if (group === 'Legumbres' || group === 'Libre Uso') {
                    groupCard.innerHTML = `
                        <div class="food-group-header">
                            <div class="food-group-title">${group}</div>
                            <div class="food-group-icon" style="background-color: ${groupColor}">
                                <i class="fas ${icon}"></i>
                            </div>
                        </div>
                        <div class="food-group-controls">
                            <button class="btn btn-view" data-group="${group}">
                                <i class="fas fa-eye"></i> Ver lista
                            </button>
                        </div>
                        ${group === 'Legumbres' ? '<div class="legumes-note">Una legumbre equivale a 1 Proteína + 1 Carbohidrato</div>' : ''}
                    `;
                } else {
                    groupCard.innerHTML = `
                        <div class="food-group-header">
                            <div class="food-group-title">${group}</div>
                            <div class="food-group-icon" style="background-color: ${progressColor}">
                                <i class="fas ${icon}"></i>
                            </div>
                        </div>
                        <div class="food-group-controls">
                            <div class="counter-section">
                                <div class="counter-controls">
                                    <button class="btn btn-icon decrement-btn" data-group="${group}">
                                        <i class="fas fa-minus"></i>
                                    </button>
                                    <div class="counter">${consumed} / ${goal}</div>
                                    <button class="btn btn-icon increment-btn" data-group="${group}">
                                        <i class="fas fa-plus"></i>
                                    </button>
                                </div>
                                <button class="btn btn-view" data-group="${group}">
                                    <i class="fas fa-eye"></i> Ver lista
                                </button>
                            </div>
                            <div class="goal-controls">
                                <div class="goal-label">Meta:</div>
                                <div class="goal-input-container">
                                    <button class="btn btn-goal goal-decrement" data-group="${group}">
                                        <i class="fas fa-minus"></i>
                                    </button>
                                    <input type="number" class="goal-input" data-group="${group}" value="${goal}" min="0" max="20">
                                    <button class="btn btn-goal goal-increment" data-group="${group}">
                                        <i class="fas fa-plus"></i>
                                    </button>
                                </div>
                            </div>
                        </div>
                    `;
                }
                
                foodGroupsContainer.appendChild(groupCard);
            });
            
            // Agregar event listeners para incrementar/decrementar consumo
            document.querySelectorAll('.increment-btn').forEach(btn => {
                btn.addEventListener('click', () => {
                    const group = btn.getAttribute('data-group');
                    appState.consumed[group]++;
                    saveState();
                    renderFoodGroups();
                    updateProgressBar();
                    
                    // Mostrar notificación si se alcanzó la meta
                    if (appState.consumed[group] === appState.dailyGoals[group]) {
                        showNotification(`¡Meta de ${group} alcanzada!`);
                    }
                });
            });
            
            document.querySelectorAll('.decrement-btn').forEach(btn => {
                btn.addEventListener('click', () => {
                    const group = btn.getAttribute('data-group');
                    if (appState.consumed[group] > 0) {
                        appState.consumed[group]--;
                        saveState();
                        renderFoodGroups();
                        updateProgressBar();
                    }
                });
            });
            
            // Agregar event listeners para incrementar/decrementar metas
            document.querySelectorAll('.goal-increment').forEach(btn => {
                btn.addEventListener('click', () => {
                    const group = btn.getAttribute('data-group');
                    const input = document.querySelector(`.goal-input[data-group="${group}"]`);
                    const value = parseInt(input.value);
                    if (value < 20) {
                        input.value = value + 1;
                        appState.dailyGoals[group] = value + 1;
                        saveState();
                        updateProgressBar();
                    }
                });
            });
            
            document.querySelectorAll('.goal-decrement').forEach(btn => {
                btn.addEventListener('click', () => {
                    const group = btn.getAttribute('data-group');
                    const input = document.querySelector(`.goal-input[data-group="${group}"]`);
                    const value = parseInt(input.value);
                    if (value > 0) {
                        input.value = value - 1;
                        appState.dailyGoals[group] = value - 1;
                        saveState();
                        updateProgressBar();
                    }
                });
            });
            
            // Event listener para cambios directos en el input de metas
            document.querySelectorAll('.goal-input').forEach(input => {
                input.addEventListener('change', () => {
                    const group = input.getAttribute('data-group');
                    const value = parseInt(input.value);
                    if (value >= 0 && value <= 20) {
                        appState.dailyGoals[group] = value;
                        saveState();
                        updateProgressBar();
                    } else {
                        input.value = appState.dailyGoals[group];
                    }
                });
            });
            
            // Event listeners para botones de ver lista
            document.querySelectorAll('.btn-view').forEach(btn => {
                btn.addEventListener('click', () => {
                    const group = btn.getAttribute('data-group');
                    showFoodList(group);
                });
            });
        }

        // Mostrar lista de alimentos de un grupo
        function showFoodList(group) {
            appState.currentFoodGroup = group;
            appState.currentView = 'foodList';
            
            document.getElementById('foodList').classList.remove('hidden');
            document.querySelector('.container').style.display = 'none';
            
            document.getElementById('foodListTitle').textContent = group;
            
            const foodListContent = document.getElementById('foodListContent');
            foodListContent.innerHTML = '';
            
            const foods = foodData[group];
            
            foods.forEach(food => {
                const foodItem = document.createElement('div');
                foodItem.className = 'food-item';
                
                foodItem.innerHTML = `
                    <div class="food-name">${food.name}</div>
                    <div class="food-details">
                        <span>Porción: ${food.portion}</span>
                        <span>Peso: ${food.weight}g</span>
                    </div>
                `;
                
                foodListContent.appendChild(foodItem);
            });
        }

        // Volver a la vista principal
        function goBack() {
            appState.currentView = 'home';
            
            document.getElementById('foodList').classList.add('hidden');
            document.querySelector('.container').style.display = 'block';
            
            // Actualizar navegación inferior
            document.querySelectorAll('.nav-item').forEach(item => {
                item.classList.remove('active');
                if (item.getAttribute('data-page') === 'home') {
                    item.classList.add('active');
                }
            });
        }

        // Mostrar diálogo de confirmación de reinicio
        function showResetDialog() {
            const dialog = document.getElementById('resetDialog');
            dialog.classList.add('show');
        }

        // Ocultar diálogo de confirmación de reinicio
        function hideResetDialog() {
            const dialog = document.getElementById('resetDialog');
            dialog.classList.remove('show');
        }

        // Resetear día
        function resetDay() {
            showResetDialog();
        }

        // Confirmar reinicio del día
        function confirmResetDay() {
            appState.consumed = {
                "Carbohidrato": 0,
                "Proteína": 0,
                "Grasa": 0,
                "Verdura libre": 0,
                "Verdura general": 0,
                "Fruta": 0,
                "Lácteo": 0,
                "Legumbres": 0,
                "Libre Uso": 0
            };
            
            saveState();
            renderFoodGroups();
            updateProgressBar();
            hideResetDialog();
            showNotification('Día reiniciado correctamente', 2000, 'success');
        }

        // Inicializar aplicación
        function initApp() {
            loadState();
            updateDate();
            renderFoodGroups();
            updateProgressBar();
            
            // Event listener para botón de volver
            document.getElementById('backBtn').addEventListener('click', goBack);
            
            // Event listeners para el diálogo de reinicio
            document.getElementById('resetDayBtn').addEventListener('click', resetDay);
            document.getElementById('confirmReset').addEventListener('click', confirmResetDay);
            document.getElementById('cancelReset').addEventListener('click', hideResetDialog);
            
            // Cerrar diálogo al hacer clic fuera
            document.getElementById('resetDialog').addEventListener('click', (e) => {
                if (e.target.id === 'resetDialog') {
                    hideResetDialog();
                }
            });
            
            // Event listeners para navegación inferior
            document.querySelectorAll('.nav-item').forEach(item => {
                item.addEventListener('click', () => {
                    const page = item.getAttribute('data-page');
                    
                    document.querySelectorAll('.nav-item').forEach(i => i.classList.remove('active'));
                    item.classList.add('active');
                    
                    if (page === 'home') {
                        goBack();
                    } else if (page === 'reset') {
                        resetDay();
                    }
                });
            });
        }

        // Iniciar aplicación cuando el DOM esté cargado
        document.addEventListener('DOMContentLoaded', initApp);
    </script>
</body>
</html>
