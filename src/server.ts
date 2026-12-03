import express, { type Request, type Response } from "express";

const app = express();

app.get("/", (_req: Request, res: Response) => {
  return res.send("Hello Docker");
});

app.get("/products", (req: Request, res: Response) => {
  return res.json([
    { id: 1, name: "product1", price: 500 },
    { id: 2, name: "product2", price: 600 },
    { id: 3, name: "product1", price: 700 },
  ]);
});

const PORT = 4000;

app.listen(PORT, () => {
  console.log(`Server running on PORT:${PORT}`);
});
