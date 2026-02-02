-- PlataformaScript.lua
-- Coloca este script DENTRO de la plataforma (Part) en Roblox Studio
-- Luego ajusta las variables de abajo según lo que necesites

-- =============================================
-- CONFIGURACIÓN (ajusta estos valores)
-- =============================================
local ALTURA_DESTINO = 50       -- Altura máxima a la que sube la plataforma (en unidades de Roblox)
local VELOCIDAD_SUBIDA = 10     -- Qué tan rápido sube (unidades por segundo). Más alto = más rápido
local VELOCIDAD_BAJADA = 8      -- Qué tan rápido baja
local TIEMPO_ARRIBA = 3         -- Segundos que se mantiene arriba antes de bajar
local TIEMPO_ABAJO = 3          -- Segundos que se mantiene abajo antes de volver a subir
local MODO = "LOOP"             -- "LOOP" = sube y baja repetido | "UNA_VEZ" = sube una vez nada más

-- =============================================
-- SCRIPT PRINCIPAL (no necesitas cambiar esto)
-- =============================================
local plataforma = script.Parent -- Asegúrate de que el script esté dentro de la plataforma
local posicionInicial = plataforma.Position
local posicionArriba = Vector3.new(posicionInicial.X, posicionInicial.Y + ALTURA_DESTINO, posicionInicial.Z)

-- Función para mover la plataforma suavemente de un punto a otro
local function moverPlataforma(destino, velocidad)
	local distancia = (plataforma.Position - destino).Magnitude
	local tiempo = distancia / velocidad

	local tweenInfo = TweenInfo.new(
		tiempo,                     -- Duración del movimiento
		Enum.EasingStyle.Quad,      -- Estilo de animación (suave)
		Enum.EasingDirection.InOut  -- Dirección del easing
	)

	local tween = game:GetService("TweenService"):Create(plataforma, tweenInfo, {Position = destino})
	tween:Play()
	tween.Completed:Wait() -- Espera a que termine el movimiento
end

-- Función principal que controla el ciclo subir/bajar
local function iniciarPlataforma()
	while true do
		-- Sube la plataforma
		print("⬆️ Plataforma subiendo...")
		moverPlataforma(posicionArriba, VELOCIDAD_SUBIDA)

		-- Espera unos segundos arriba
		print("⏳ Esperando arriba...")
		task.wait(TIEMPO_ARRIBA)

		-- Si el modo es "UNA_VEZ", se detiene aquí
		if MODO == "UNA_VEZ" then
			print("✅ Plataforma llegó arriba. Modo: UNA_VEZ")
			break
		end

		-- Baja la plataforma
		print("⬇️ Plataforma bajando...")
		moverPlataforma(posicionInicial, VELOCIDAD_BAJADA)

		-- Espera unos segundos abajo
		print("⏳ Esperando abajo...")
		task.wait(TIEMPO_ABAJO)
	end
end

-- Inicia el movimiento
iniciarPlataforma()
