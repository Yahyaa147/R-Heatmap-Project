# Titanic Survival Analysis Project (R & Plumber API)

**Student Information:**
*   **Name:** Yahya Özden
*   **Student ID:** 231118008
*   **Department:** Software Engineering (Yazılım Mühendisliği)
*   **Instructors:** Nurettin Şenyer & Ömer Durmuş

---

## 🎥 Video Demo
**Watch the project in action:** [https://youtu.be/V1D3Jio4L5g](https://youtu.be/V1D3Jio4L5g)

---

## 📊 Visual Output
The following heatmap is generated dynamically by the R API. It clearly shows the correlation between Ticket Class and Survival Rate.

![Titanic Survival Heatmap](heatmap.png)

*(Note: 1st Class passengers had a 63% survival rate, while 3rd Class passengers had only a 24% survival rate.)*

---

## 📝 Project Overview
This project is a prototype for an automated data analysis tool built with **R**. It fulfills the assignment requirements to design a system that takes a dataset and generates professional visualizations to answer specific research questions.

**Research Question:** "Is there a significant difference in survival rates based on Ticket Class on the Titanic?"

## 🛠 Tech Stack
*   **Language:** R
*   **API Framework:** Plumber (to serve the results as a web endpoint)
*   **Data Manipulation:** dplyr (for cleaning and calculating percentages)
*   **Visualization:** ggplot2 (for generating the Heatmap)

## 📂 Project Structure
*   `titanic_api.R`: The core logic. It downloads the raw Titanic data, cleans it, calculates survival percentages by class, and generates a heatmap.
*   `run_api.R`: A helper script that manages package installation and starts the API server.
*   `run_project.bat`: A Windows batch script to automatically find R and launch the project.

## 🚀 How to Run
1.  **Prerequisite:** Ensure [R for Windows](https://cran.r-project.org/bin/windows/base/) is installed.
2.  **Launch:** Double-click `run_project.bat` or run it in the terminal:
    ```powershell
    .\run_project.bat
    ```
3.  **View Results:** Open your browser to:
    *   [http://127.0.0.1:8000/plot_survival_heatmap](http://127.0.0.1:8000/plot_survival_heatmap)

## 📈 Analysis Results
The generated heatmap demonstrates a clear correlation between socio-economic status and survival:
*   **1st Class Passengers:** Had a significantly higher survival rate (~63%).
*   **3rd Class Passengers:** Had a significantly higher fatality rate (~76%).
