# Banco de Preguntas — POO (Programación Orientada a Objetos)

Fuente: Evaluativo I — AED2 (2026-04-08)

---

### P1 — EMPAREJAR
**Concepto**: Pilares de POO
**Dificultad**: baja

**Enunciado**: Empareje cada concepto de POO con su definición correcta.

Conceptos: Encapsulamiento | Polimorfismo | Herencia

Definiciones:
- Mecanismo que permite que una clase adquiera propiedades y comportamientos de otra clase.
- Capacidad de un objeto para tomar muchas formas o para ser tratado como un objeto de su superclase.
- Ocultar los detalles de implementación y proporcionar una interfaz controlada para interactuar con un objeto.

**Respuesta correcta**:
- Encapsulamiento → Ocultar los detalles de implementación y proporcionar una interfaz controlada para interactuar con un objeto.
- Polimorfismo → Capacidad de un objeto para tomar muchas formas o para ser tratado como un objeto de su superclase.
- Herencia → Mecanismo que permite que una clase adquiera propiedades y comportamientos de otra clase.

**Explicación**:
Los tres pilares de POO tienen definiciones precisas. El encapsulamiento oculta el estado interno. El polimorfismo permite que un objeto sea tratado como su supertipo. La herencia transmite propiedades de padre a hijo.

**Conceptos clave**:
- Encapsulamiento
- Polimorfismo
- Herencia

---

### P2 — MULTIPLE_CHOICE
**Concepto**: Tipo de referencia vs tipo de objeto, compile-time error
**Dificultad**: media

**Enunciado**: Considera el siguiente código Java. ¿Cuál será el resultado al ejecutar MainClass?

```java
public class Animal {
    public void hacerSonido() {
        System.out.println("Animal haciendo sonido");
    }
}

public class Perro extends Animal {
    @Override
    public void hacerSonido() {
        System.out.println("Guau guau");
    }

    public void moverCola() {
        System.out.println("Moviendo la cola");
    }
}

public class MainClass {
    public static void main(String[] args) {
        Animal miAnimal = new Perro();
        miAnimal.hacerSonido();
        miAnimal.moverCola();
    }
}
```

**Opciones**:
- a) Se imprimirá "Guau guau" seguido de "Moviendo la cola"
- b) Se imprimirá "Guau guau" y luego el código no compilará debido a un error en la línea `miAnimal.moverCola()`
- c) Se imprimirá "Animal haciendo sonido" seguido de "Moviendo la cola"
- d) Se imprimirá "Animal haciendo sonido" y luego el código no compilará debido a un error en la línea `miAnimal.moverCola()`

**Respuesta correcta**: b

**Explicación**:
Traza conceptual:
1. `miAnimal` está declarado como tipo `Animal` (tipo de referencia)
2. El objeto real es `new Perro()` (tipo de objeto)
3. `miAnimal.hacerSonido()` → compila (Animal tiene ese método) → en runtime ejecuta la versión de Perro → "Guau guau"
4. `miAnimal.moverCola()` → ERROR DE COMPILACIÓN: `Animal` no tiene `moverCola()`, el compilador solo mira el tipo de la referencia

Como hay error de compilación, el programa no corre en absoluto. La opción b es correcta porque identifica correctamente qué método se habría ejecutado (polimorfismo) y la causa del error.

**Conceptos clave**:
- Tipo de referencia determina acceso en compilación
- Tipo de objeto determina ejecución en runtime
- compile-time error vs runtime error
- Polimorfismo por sobreescritura (@Override)

---

### P3 — MULTIPLE_CHOICE
**Concepto**: Transición a POO — encapsulamiento de estado y comportamiento
**Dificultad**: media

**Enunciado**: Un equipo migra un sistema de biblioteca de programación estructurada a POO. Tenían funciones `prestarLibro(int idLibro, int idUsuario)` y `devolverLibro(int idLibro)`. ¿Cuál opción representa mejor la transición correcta a POO?

**Opciones**:
- a) Mantener las mismas funciones pero agruparlas en una clase llamada Biblioteca como métodos estáticos.
- b) Crear métodos globales que reciban objetos: `prestar(Libro libro, Usuario usuario)` y `devolver(Libro libro)`.
- c) Crear una clase `BibliotecaManager` con métodos estáticos `prestarLibro(int idLibro, int idUsuario)` y `devolverLibro(int idLibro)`.
- d) Crear una clase `Libro` con métodos `prestar(Usuario usuario)` y `devolver()`, donde cada libro gestiona su propio estado de préstamo.

**Respuesta correcta**: d

**Explicación**:
La opción d es la única que aplica POO correctamente:
- El estado (prestado/disponible) y el comportamiento (prestar/devolver) están en el mismo objeto
- Se trabaja con objetos reales, no con IDs primitivos
- Cada `Libro` es responsable de su propio ciclo de vida

Las otras opciones son programación estructurada disfrazada:
- a y c: métodos estáticos = funciones globales dentro de una clase, no es POO real
- b: sigue siendo un método "externo" al objeto, sin encapsulamiento real

**Conceptos clave**:
- Encapsulamiento de estado + comportamiento
- Responsabilidad del objeto
- Métodos estáticos no son POO real

---

### P4 — MULTIPLE_CHOICE
**Concepto**: Sobrecarga de métodos (Overloading)
**Dificultad**: baja

**Enunciado**: ¿Cuál de las siguientes afirmaciones es correcta respecto a este código?

```java
public class Calculadora {
    public int sumar(int a, int b) { return a + b; }
    public double sumar(double a, double b) { return a + b; }
    public int sumar(int a, int b, int c) { return a + b + c; }
    public String sumar(String a, String b) { return a + b; }
}
```

**Opciones**:
- a) La sobrecarga funciona solo para los tres métodos numéricos, pero no para el método que devuelve String.
- b) Este código no compilará porque Java no permite múltiples métodos con el mismo nombre.
- c) Este código demuestra correctamente la sobrecarga de métodos, donde múltiples métodos pueden tener el mismo nombre pero deben diferir en su lista de parámetros.
- d) Este código compilará pero no se consideran sobrecargados porque tienen diferentes tipos de retorno.

**Respuesta correcta**: c

**Explicación**:
La sobrecarga requiere diferencia en la lista de parámetros (tipo, número u orden). Los cuatro métodos cumplen eso:
- `sumar(int, int)` — 2 enteros
- `sumar(double, double)` — 2 doubles
- `sumar(int, int, int)` — 3 enteros
- `sumar(String, String)` — 2 Strings

Errores en las otras opciones:
- a: String también es válido para sobrecarga
- b: Java sí permite múltiples métodos con el mismo nombre si difieren en parámetros
- d: el tipo de retorno NO define la sobrecarga, pero tampoco impide que sean sobrecargados

**Conceptos clave**:
- Sobrecarga (Overloading)
- Lista de parámetros como diferenciador
- El tipo de retorno no cuenta para sobrecarga

---

### P5 — MULTIPLE_CHOICE
**Concepto**: Variables y métodos estáticos
**Dificultad**: media

**Enunciado**: ¿Cuál de las siguientes afirmaciones es correcta sobre este código?

```java
public class Utilidades {
    public static int contador = 0;
    public static void incrementarContador() { contador++; }
    public void resetearContador() { contador = 0; }
}

public class TestUtilidades {
    public static void main(String[] args) {
        Utilidades.incrementarContador();
        System.out.println(Utilidades.contador);

        Utilidades u1 = new Utilidades();
        u1.resetearContador();

        Utilidades u2 = new Utilidades();
        u2.incrementarContador();
        System.out.println(u2.contador);
    }
}
```

**Opciones**:
- a) Imprimirá 1 seguido de 1, ya que cada instancia tiene su propia copia de `contador`.
- b) Imprimirá 1 seguido de 1, porque `u1.resetearContador()` resetea a 0 y luego `u2.incrementarContador()` lo incrementa a 1.
- c) Imprimirá 1 seguido de 2, porque cada llamada a `incrementarContador()` aumenta el contador compartido.
- d) El código no compilará porque se llama al método estático desde una instancia (`u2.incrementarContador()`).

**Respuesta correcta**: b

**Explicación**:
Traza de ejecución:
1. `Utilidades.incrementarContador()` → contador = 1
2. `println(Utilidades.contador)` → **imprime 1**
3. `u1.resetearContador()` → contador = 0
4. `u2.incrementarContador()` → contador = 1
5. `println(u2.contador)` → **imprime 1**

`contador` es `static` → compartido por todas las instancias y la clase misma. No hay copias individuales.
La opción d es incorrecta: Java permite llamar métodos estáticos desde una instancia (genera advertencia del compilador, pero compila y ejecuta correctamente).

**Conceptos clave**:
- Variables estáticas son compartidas (no por instancia)
- Métodos estáticos llamados desde instancia compilan con advertencia
- Traza de ejecución paso a paso

---

### P6 — VERDADERO_FALSO
**Concepto**: Constructor y herencia — super() implícito
**Dificultad**: media

**Enunciado**: El siguiente código Java compilará sin errores. ¿Verdadero o Falso?

```java
public class Persona {
    private String nombre;
    public Persona(String nombre) {
        this.nombre = nombre;
    }
}

public class Estudiante extends Persona {
    private int codigo;
    public Estudiante(int codigo) {
        this.codigo = codigo;
    }
}
```

**Respuesta correcta**: Falso

**Explicación**:
El constructor de `Estudiante` no llama explícitamente a ningún constructor de `Persona`. Java intenta insertar `super()` implícitamente, pero `Persona` no tiene constructor sin argumentos — solo tiene `Persona(String nombre)`.

Error de compilación: `There is no default constructor available in 'Persona'`

Solución correcta:
```java
public Estudiante(String nombre, int codigo) {
    super(nombre); // llamada explícita al constructor padre
    this.codigo = codigo;
}
```

**Conceptos clave**:
- super() implícito al inicio del constructor hijo
- Si el padre no tiene constructor vacío, el hijo debe llamar super(args) explícitamente
- Error de compilación, no de runtime

---

### P7 — EMPAREJAR
**Concepto**: Modificadores de acceso
**Dificultad**: baja

**Enunciado**: Relaciona cada modificador de acceso en Java con su descripción correcta.

Modificadores: private | default (sin modificador) | public | protected

Descripciones:
- Accesible dentro del mismo paquete y por subclases
- Accesible solo dentro de la misma clase
- Accesible desde cualquier clase
- Accesible solo dentro del mismo paquete

**Respuesta correcta**:
- private → Accesible solo dentro de la misma clase
- default (sin modificador) → Accesible solo dentro del mismo paquete
- public → Accesible desde cualquier clase
- protected → Accesible dentro del mismo paquete y por subclases

**Explicación**:
El orden de mayor a menor restricción es: private < default < protected < public.
`protected` es el único que cruza paquetes (solo para subclases).

**Conceptos clave**:
- Modificadores de acceso
- Encapsulamiento
- Paquetes en Java

---

### P8 — MULTIPLE_CHOICE
**Concepto**: Clase abstracta vs interfaz
**Dificultad**: media

**Enunciado**: ¿Cuál de las siguientes afirmaciones es INCORRECTA sobre la diferencia entre clases abstractas e interfaces en Java?

**Opciones**:
- a) Las clases abstractas pueden tener constructores, mientras que las interfaces no.
- b) Una clase puede implementar múltiples interfaces, pero solo puede extender una clase abstracta.
- c) Las interfaces pueden tener métodos con implementación y variables de instancia, al igual que las clases abstractas.
- d) Las clases abstractas pueden tener métodos abstractos y no abstractos, mientras que las interfaces (antes de Java 8) solo podían tener métodos abstractos.

**Respuesta correcta**: c

**Explicación**:
La opción c es INCORRECTA porque las interfaces NO pueden tener variables de instancia. Solo admiten constantes (`public static final`).

Desde Java 8, las interfaces sí pueden tener métodos `default` y `static` con implementación, pero eso no las hace equivalentes a las clases abstractas — siguen sin poder tener variables de instancia ni constructores.

Tabla comparativa:
| | Clase abstracta | Interfaz |
|---|---|---|
| Constructor | Sí | No |
| Variables de instancia | Sí | No (solo constantes) |
| Herencia múltiple | No | Sí |
| Métodos con implementación | Sí | Sí (desde Java 8) |

**Conceptos clave**:
- Interfaces no tienen variables de instancia
- Constantes en interfaces: public static final
- Diferencias clase abstracta vs interfaz
- Java 8: métodos default y static en interfaces

---

### P9 — VERDADERO_FALSO
**Concepto**: Orden de ejecución de constructores en herencia
**Dificultad**: baja

**Enunciado**: En Java, cuando se trabaja con herencia, el constructor de la clase hija se ejecuta antes que el constructor de la clase padre. ¿Verdadero o Falso?

**Respuesta correcta**: Falso

**Explicación**:
El constructor del padre se ejecuta PRIMERO. Java garantiza que `super()` (explícito o implícito) se llama al inicio del constructor hijo, asegurando que el padre esté completamente inicializado antes que el hijo.

Orden de ejecución: Abuelo → Padre → Hijo

Esto tiene sentido: el hijo puede depender del estado del padre, así que el padre debe inicializarse primero.

**Conceptos clave**:
- Orden de constructores en herencia
- super() se ejecuta primero
- Cadena de inicialización

---

### P10 — MULTIPLE_CHOICE
**Concepto**: Herencia vs Composición
**Dificultad**: alta

**Enunciado**: Un equipo debate entre herencia y composición para modelar `Estudiante` y `Profesor` a partir de `Persona`. ¿Cuál afirmación es más precisa?

```java
// Enfoque 1 - Herencia
public class Estudiante extends Persona { ... }

// Enfoque 2 - Composición
public class Estudiante {
    private Persona persona;
    ...
}
```

**Opciones**:
- a) El Enfoque 1 (herencia) es siempre preferible porque permite reutilizar código de manera más eficiente.
- b) El Enfoque 2 (composición) debería utilizarse solo cuando se necesita simular herencia múltiple en Java.
- c) El Enfoque 2 (composición) ofrece mayor flexibilidad para cambiar el comportamiento en tiempo de ejecución y evita algunos problemas de la herencia, como el "frágil base class".
- d) El Enfoque 1 y el Enfoque 2 son técnicamente idénticos en términos de funcionalidad y solo difieren en la sintaxis.

**Respuesta correcta**: c

**Explicación**:
La composición ofrece ventajas reales frente a la herencia:
- Permite cambiar el objeto `Persona` en runtime
- Evita el **fragile base class problem**: cambios en `Persona` no rompen inesperadamente las subclases
- Reduce el acoplamiento entre clases

Errores en las otras opciones:
- a: La herencia no es siempre preferible; "prefer composition over inheritance" es un principio clásico (Effective Java, Joshua Bloch)
- b: La composición no existe solo para simular herencia múltiple
- d: Son conceptualmente distintos: herencia = "es-un", composición = "tiene-un"

Nota: En este caso específico (Estudiante Y Profesor SÍ SON Personas), la herencia puede ser apropiada. Pero la afirmación más técnicamente correcta y precisa sobre las diferencias entre ambos enfoques es c.

**Conceptos clave**:
- Herencia "es-un" vs composición "tiene-un"
- Fragile base class problem
- Acoplamiento
- Prefer composition over inheritance
