import express from "express";
import cors from "cors";
import { randomUUID } from "crypto"; // Corrigido o nome
import fs from "fs";

const app = express();
app.use(cors());
app.use(express.json());

const db_file = "./data.json";

function readData() {
  if (!fs.existsSync(db_file)) return { tasks: [] };
  const data = fs.readFileSync(db_file);
  return JSON.parse(data);
}

function saveData(data) {
  fs.writeFileSync(db_file, JSON.stringify(data, null, 2));
}

// ROTA GET - Listar
app.get("/tasks", (req, res) => {
  const data = readData();
  res.json(data.tasks);
});

// ROTA POST - ADICIONAR (Corrigida de /users para /tasks)
app.post("/tasks", (req, res) => {
  const data = readData();
  const novaTask = {
    id: Date.now(), // Usando timestamp para ser um ID numérico (int) como o Flutter espera
    title: req.body.title,
    description: req.body.description,
    isDone: false,
  };

  data.tasks.push(novaTask); // Adiciona à lista
  saveData(data); // SALVA no ficheiro json

  res.status(201).json(novaTask); // Retorna o objeto criado para o Flutter
});

// ROTA DELETE (Corrigida)
app.delete("/tasks/:id", (req, res) => {
  const data = readData();
  const id = parseInt(req.params.id);
  data.tasks = data.tasks.filter((t) => t.id !== id);
  saveData(data);
  res.json({ msg: "Removido" });
});

app.put("/tasks/:id", (req, res) => {
  const data = readData();
  const id = parseInt(req.params.id);

  const index = data.tasks.findIndex((t) => t.id === id);
  if (index !== -1) {
    data.tasks[index] = {
      id: req.body,id,
      title: req.body.title,
      description: req.body.description,
      isDone: data.tasks[index].isDone
    };
    saveData(data);

    res.json(data.tasks[index]);
  } else {
    res.status(404).json({ msg: "Não foi possível atualizar" });
  }
});

app.patch("/tasks/:id", (req, res) => {
  const data = readData();
  const id = parseInt(req.params.id);
  const taskIndex = data.tasks.findIndex((t) => t.id === id);

  if (taskIndex !== -1) {
    // Atualiza apenas o campo isDone
    data.tasks[taskIndex].isDone = req.body.isDone;
    saveData(data);
    res.json(data.tasks[taskIndex]);
  } else {
    res.status(404).json({ msg: "Tarefa não encontrada" });
  }
});

const port = 3020;
app.listen(port, "0.0.0.0", () => {
  console.log(`Servidor rodando em http://localhost:${port}`);
});
