
const request = require('supertest');
const app = require('../src/app');

describe('Application API', () => {
    test('GET / returns application information', async () => {
        const response = await request(app).get('/');

        expect(response.statusCode).toBe(200);
        expect(response.body).toEqual({
            message: 'Devops',
            version: '1.0.0'
        });
    });

    test('GET /health returns healthy status', async () => {
        const response = await request(app).get('/health');

        expect(response.statusCode).toBe(200);
        expect(response.body.status).toBe('healthy');
        expect(response.body.uptime).toBeGreaterThanOrEqual(0);
    });

    test('Unknown endpoint returns 404', async () => {
        const response = await request(app).get('/unknown');

        expect(response.statusCode).toBe(404);
    });
});
