# React + Vite

This template provides a minimal setup to get React working in Vite with HMR and some ESLint rules.

Currently, two official plugins are available:

- [@vitejs/plugin-react](https://github.com/vitejs/vite-plugin-react/blob/main/packages/plugin-react/README.md) uses [Babel](https://babeljs.io/) for Fast Refresh
- [@vitejs/plugin-react-swc](https://github.com/vitejs/vite-plugin-react-swc) uses [SWC](https://swc.rs/) for Fast Refresh




## 💾 2. Persistencia de Datos (Capa Frontend)

Este repositorio corresponde exclusivamente a la capa de **Frontend** (Interfaz de Usuario) de InnovaTech. Al ser una aplicación cliente basada en componentes web estáticos (servidos mediante Nginx), se comporta como un servicio **Stateless** (sin estado). 

Por lo tanto:
* **No requiere Volúmenes:** No maneja almacenamiento local de bases de datos ni archivos críticos en el contenedor del Frontend, por lo que no se implementaron *Named Volumes* ni *Bind Mounts* en este módulo específico.
* **Persistencia Centralizada:** Toda la persistencia de datos del ecosistema está delegada y centralizada exclusivamente en las capas correspondientes de los módulos de **Ventas** y **Despachos**, mediante los volúmenes administrados detallados en sus respectivos repositorios y en el orquestador global.
