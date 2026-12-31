const request = require('supertest');

jest.mock('../src/db', () => ({
  query: jest.fn(),
  initDb: jest.fn().mockResolvedValue(),
}));

const db = require('../src/db');
const app = require('../src/app');

describe('CRUD API', () => {
  beforeEach(() => {
    jest.clearAllMocks();
  });

  test('GET /health returns ok when database responds', async () => {
    db.query.mockResolvedValueOnce({ rows: [{ '?column?': 1 }] });
    const res = await request(app).get('/health');
    expect(res.statusCode).toBe(200);
    expect(res.body.status).toBe('ok');
  });

  test('GET /api/items returns list of items', async () => {
    db.query.mockResolvedValueOnce({
      rows: [{ id: 1, title: 'Test task', done: false }],
    });
    const res = await request(app).get('/api/items');
    expect(res.statusCode).toBe(200);
    expect(res.body).toHaveLength(1);
    expect(res.body[0].title).toBe('Test task');
  });

  test('POST /api/items creates a new item', async () => {
    db.query.mockResolvedValueOnce({
      rows: [{ id: 2, title: 'New task', done: false }],
    });
    const res = await request(app).post('/api/items').send({ title: 'New task' });
    expect(res.statusCode).toBe(201);
    expect(res.body.title).toBe('New task');
  });

  test('POST /api/items returns 400 when title is empty', async () => {
    const res = await request(app).post('/api/items').send({ title: '   ' });
    expect(res.statusCode).toBe(400);
  });
});
