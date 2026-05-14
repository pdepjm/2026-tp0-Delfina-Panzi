module Library where
import PdePreludat

doble :: Number -> Number
doble numero = numero + numero

type Interes = String
data Personaje = UnPersonaje {
    ansiedad :: Number,
    grado :: Grado,
    intereses :: [Interes]
} deriving Show

data Grado = Ninguno | Ingenieria | Doctorado | Nobel  deriving (Show, Eq, Ord)

sheldon :: Personaje
sheldon = UnPersonaje {
    ansiedad = 30,
    grado = Nobel,
    intereses = ["Star Trek", "Física", "Videojuegos", "Trenes"]
}

leonard :: Personaje
leonard = UnPersonaje {
    ansiedad = 80,
    grado = Doctorado,
    intereses = ["Comics", "Videojuegos"]
}

howard :: Personaje
howard = UnPersonaje {
    ansiedad = 90,
    grado = Ingenieria,
    intereses = ["Magia", "Cinturones", "Cohetes"]
}

amy :: Personaje
amy = UnPersonaje {
    ansiedad = 50,
    grado = Doctorado,
    intereses = ["Neurobiología", "Arpa"]
}

penny :: Personaje
penny = UnPersonaje {
    ansiedad = 20,
    grado = Ninguno,
    intereses = ["Actuacion", "Maquillaje"]
}

type Grupo = [Personaje]

departamento4A :: Grupo
departamento4A = [leonard,sheldon]

vecinos :: Grupo
vecinos = [leonard,penny]

sonRespetables :: Grupo->Bool
sonRespetables = all (gradoMayor)

gradoMayor :: Personaje->Bool
gradoMayor personaje = grado personaje == Doctorado || grado personaje == Nobel

type Actividad = Personaje->Personaje

nocheDeHalo :: Actividad
nocheDeHalo personaje = modificarAnsiedad (-10) (agregarInteresSiPuede "Videojuego" personaje)

modificarAnsiedad :: Number->Personaje->Personaje
modificarAnsiedad cantidad personaje = personaje{ansiedad = ansiedad personaje + cantidad }

tieneInteres :: Personaje ->Interes->Bool
tieneInteres personaje interes = elem interes (intereses personaje)

agregarInteres :: Personaje->Interes->Personaje
agregarInteres personaje interes = personaje{intereses=  interes : intereses personaje}


agregarInteresSiPuede :: Interes -> Personaje -> Personaje
agregarInteresSiPuede interes personaje | tieneInteres personaje interes = personaje
                                        | otherwise = agregarInteres personaje interes

agregarActividad :: Actividad->Grupo->Grupo
agregarActividad actividad grupo = map actividad grupo 

paintball :: Actividad
paintball personaje = (modificarAnsiedad (20) . agregarInteresSiPuede "Videojuego") personaje

estaAnsioso :: Personaje ->Bool
estaAnsioso  = (>80) . ansiedad 



cuantosIntereses :: Personaje -> Number
cuantosIntereses = length . intereses 

esObsesivo ::  Personaje ->Bool
esObsesivo personaje = cuantosIntereses personaje >= 3 

hayUnObsesivo :: Grupo->Grupo -- enrealidad esto devuelve los obsesivos 
hayUnObsesivo grupo = filter esObsesivo grupo 

crisisTotal :: Grupo->Bool
crisisTotal grupo = nivelAnsiedadGrupo grupo > 300 

nivelAnsiedadGrupo :: Grupo->Number
nivelAnsiedadGrupo grupo= sum(map ansiedad grupo)

type Delegacion = [Grupo]


potencialEstres :: Grupo -> Number
potencialEstres grupo = (nivelAnsiedadGrupo.agregarActividad paintball )grupo


grupoEsApto :: Grupo->Bool
grupoEsApto grupo = (potencialEstres grupo <200) && (sonRespetables grupo)  

data Expedicion = UnaExpedicion {
    nombre :: String,
    delegacion :: Delegacion,
    eventoPrincipal :: Evento
}

type Evento = Grupo->Grupo

aumentarAnsiedadDe :: Grupo -> Grupo
aumentarAnsiedadDe grupo =  map modificarAnsiedadPorTormenta grupo

modificarAnsiedadPorTormenta :: Personaje -> Personaje
modificarAnsiedadPorTormenta personaje = modificarAnsiedad 20 personaje

necesitaUnTe :: Personaje->Bool
necesitaUnTe personaje = estaAnsioso personaje

cuantosNecesitanUnTe :: Grupo -> Number
cuantosNecesitanUnTe grupo = (length .filter necesitaUnTe) grupo

nivelDePeligrosidad :: Grupo->Evento ->Number
nivelDePeligrosidad grupo evento = (cuantosNecesitanUnTe.evento)grupo

seDebeCancelar :: Grupo->Evento->Bool
seDebeCancelar grupo evento = crisisTotal grupo || nivelDePeligrosidad grupo evento>2 

-- me embole con el tema de delegacion asi que quedo todo como grupos :(