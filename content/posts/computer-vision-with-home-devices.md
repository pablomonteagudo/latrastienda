---
title: "Visión artificial con dispositivos sencillos"
date: "2025-06-22T20:07:59"
slug: "computer-vision-with-home-devices"
categories: ["tecnologia-y-ciencias"]
section: "Tecnología y ciencias"
summary: "En este blog muestro paso a paso cómo construir una solución de visión artificial que permite la detección de objetos y la emisión de alarmas si dicha detección se realiza en un perímetro geográfico determinado. El modelo de computer visión se despliega en el Edge en una Raspberrypi, mientras que el procesado de los mensajes se lleva a cabo en la nube de AWS."
---

En este blog muestro paso a paso cómo construir una solución de visión artificial que permite la detección de objetos y la emisión de alarmas si dicha detección se realiza en un perímetro geográfico determinado. El modelo de computer visión se despliega en el Edge en una Raspberrypi [(https://www.raspberrypi.com/products/raspberry-pi-4-model-b/)](https://www.raspberrypi.com/products/raspberry-pi-4-model-b/), mientras que el procesado de los mensajes se lleva a cabo en la nube de AWS.

Como GPS se utiliza el del teléfono móvil, que emite las coordenadas por Bluetooth a la Raspberrypi. El móvil también se utiliza como punto de acceso para connectividad con la nube.

Se hace uso de servicios AWS IoT para la gestión del dispositivo y la emisión de mensajes -con MQTT- . Para la detección en una geovalla, se utiliza Amazon Location Service.

![](/wp-content/uploads/2026/04/158ba-picture_devices.jpeg) ![](/wp-content/uploads/2026/04/b2125-architecture.jpg)

La secuencia con los pasos enlazados es:

[Paso0](https://github.com/rodzanto/ml-workshop/blob/master/machine-learning/computer-vision-end-to-end/README.md) -- [Paso1](https://github.com/rodzanto/ml-workshop/blob/master/machine-learning/computer-vision-end-to-end/1.-Setup%20Raspberry%20Pi/1.step.md) -- [Paso2](https://github.com/rodzanto/ml-workshop/blob/master/machine-learning/computer-vision-end-to-end/2.-IoT-Greengrass-Core-software/2.1.-step.md) -- [Paso3](https://github.com/rodzanto/ml-workshop/blob/master/machine-learning/computer-vision-end-to-end/2.-IoT-Greengrass-Core-software/2.2.-step.md) -- [Paso4](https://github.com/rodzanto/ml-workshop/blob/master/machine-learning/computer-vision-end-to-end/3.-Create-Greengrass-component/3.-step.md) -- [Paso5](https://github.com/rodzanto/ml-workshop/blob/master/machine-learning/computer-vision-end-to-end/4.-Deploy-to-the-edge-and-see-it-in-action/4-step.md) -- [Paso6](https://github.com/rodzanto/ml-workshop/blob/master/machine-learning/computer-vision-end-to-end/5.-Setup-a-geofence/5.-step.md)

[Ir](https://github.com/rodzanto/ml-workshop/tree/master/machine-learning/computer-vision-end-to-end)
