# Evidencia GA7-220501096-AA2-EV02: Módulos de software codificados y probados

Este repositorio contiene la evidencia solicitada por el SENA referente a la codificación de un módulo web en Java utilizando Servlets y JSP. Se ha tomado como base la idea de un **Cibercafé**, desarrollando específicamente un módulo para la **Gestión de Equipos**.

## 📌 Cumplimiento de los Requerimientos
1. **Basado en el ciclo del software y artefactos previos:** El desarrollo responde a la necesidad de gestionar equipos y controlar su estado en un Cibercafé.
2. **Uso de herramientas de versionamiento:** El proyecto fue inicializado y subido a este repositorio Git.
3. **Módulo enfocado a Web con Servlets (Java):** Se creó la clase `ComputerServlet` que actúa como controlador.
4. **Formularios HTML con servlets:** La vista principal (`index.jsp`) cuenta con un formulario que captura la información del equipo y la envía al Servlet.
5. **Uso de métodos GET y POST:**
   - **GET:** Utilizado en el Servlet para pasar la lista actual de equipos a la vista JSP.
   - **POST:** Utilizado para recibir la información del formulario HTML y guardar el nuevo equipo.
6. **Elementos JSP:** Se implementaron tanto elementos de la librería JSTL (como `<c:forEach>` para iterar la tabla, `<c:choose>`, `<c:if>`) como *Scriptlets* clásicos (`<%= appName %>`) para la renderización dinámica.

---

## 🚀 Tutorial: Cómo ejecutar y probar el proyecto en Apache NetBeans

### Requisitos previos
- Tener instalado **Apache NetBeans**.
- Tener configurado un servidor de aplicaciones dentro de NetBeans (por ejemplo, **Apache Tomcat** o **GlassFish/Payara**). *Nota: No se necesita XAMPP.*

### Paso 1: Abrir el proyecto
1. Abre NetBeans.
2. Ve al menú superior y haz clic en **File** > **Open Project...** (o presiona `Ctrl + Shift + O`).
3. Navega hasta la carpeta descargada o clonada del repositorio y selecciona la carpeta raíz llamada **`CiberCafeWeb`**.
   *(Notarás que NetBeans la reconoce automáticamente con un ícono que incluye una pequeña "M", indicando que es un proyecto Maven).*
4. Haz clic en **Open Project**.

### Paso 2: Ejecutar el proyecto
1. En el panel izquierdo de **Projects**, haz clic derecho sobre el proyecto **`CiberCafeWeb`**.
2. Selecciona la opción **Run** (o presiona la tecla `F6`).
3. Si es la primera vez que ejecutas un proyecto web en NetBeans, te abrirá una ventana emergente para **seleccionar el servidor**. Selecciona Apache Tomcat o GlassFish y asegúrate de marcar la casilla *"Remember in Current IDE Session"*.
4. NetBeans compilará el proyecto con Maven y luego desplegará la aplicación en el servidor automáticamente.

### Paso 3: Probar la aplicación
1. Tras compilar, NetBeans abrirá tu navegador web predeterminado automáticamente en la URL del proyecto.
2. En la pantalla principal verás:
   - **Lista de Equipos:** Al entrar por primera vez, verás equipos precargados (esto se muestra a través del método **GET**).
   - **Añadir Nuevo Equipo:** Usa el formulario para escribir un nombre, seleccionar un estado y haz clic en *Guardar Equipo*. Esto activará el método **POST**, y verás que la página se actualiza y el nuevo equipo aparece al final de la tabla (renderizado mediante elementos **JSP**).
