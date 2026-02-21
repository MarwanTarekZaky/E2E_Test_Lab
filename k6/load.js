
import http from 'k6/http';
import { sleep, check } from 'k6';
import { Trend } from 'k6/metrics';

export let options = {
  thresholds: {
    http_req_duration: ['p(95)<800'],
    'chat_duration': ['p(95)<1500']
  },
  scenarios: {
    search_scenario: {
      executor: 'ramping-vus',
      startVUs: 0,
      stages: [
        { duration: '10s', target: 5 },
        { duration: '20s', target: 10 },
        { duration: '10s', target: 0 },
      ],
      exec: 'search'
    },
    chat_scenario: {
      executor: 'constant-vus',
      vus: 5,
      duration: '30s',
      exec: 'chat'
    }
  }
};

const RAG = __ENV.RAG_API_BASE || 'http://localhost:8086';
const chatTrend = new Trend('chat_duration');

export function search(){
  const res = http.get(`${RAG}/api/search?q=hello&k=4`);
  check(res, { 'status 200': (r) => r.status === 200 });
  sleep(1);
}

export function chat(){
  const payload = { query: 'Summarize the knowledge base', k: 4 };
  const res = http.post(`${RAG}/api/chat`, payload, { headers: { 'Content-Type': 'application/x-www-form-urlencoded' }});
  chatTrend.add(res.timings.duration);
  check(res, { 'status 200': (r) => r.status === 200 });
  sleep(1);
}
