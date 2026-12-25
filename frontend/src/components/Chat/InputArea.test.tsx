import { createElement } from 'react';
import { renderToStaticMarkup } from 'react-dom/server';
import { beforeEach, describe, expect, it, vi } from 'vitest';

const mockStore = vi.hoisted(() => ({
  state: {
    activeId: null,
    selectedModel: '',
    streamState: {
      conversationId: null,
      isStreaming: false,
      phase: '',
      elapsedMs: 0,
      activeToolCalls: [],
      content: '',
    },
    messages: [],
    settings: { speechEnabled: false, maxTokens: 1024, temperature: 0.7 },
    createConversation: () => 'conversation',
    addMessage: () => {},
    updateLastAssistant: () => {},
    setStreamState: () => {},
    resetStream: () => {},
    modelLoading: false,
    modelsLoading: true,
    deepResearch: false,
    setDeepResearch: () => {},
  },
}));

vi.mock('../../lib/store', () => ({
  useAppStore: Object.assign(
    (selector: (state: typeof mockStore.state) => unknown) =>
      selector(mockStore.state),
    { getState: () => mockStore.state },
  ),
  generateId: () => 'message-id',
}));

vi.mock('../../hooks/useSpeech', () => ({
  useSpeech: () => ({
    state: 'idle',
    error: null,
    available: false,
    startRecording: () => {},
    stopRecording: () => {},
  }),
}));

vi.mock('./MicButton', () => ({ MicButton: () => null }));

import { InputArea } from './InputArea';

describe('InputArea model loading', () => {
  beforeEach(() => {
    mockStore.state.selectedModel = '';
    mockStore.state.modelsLoading = true;
  });

  it('disables chat input while the initial model list is loading', () => {
    const html = renderToStaticMarkup(createElement(InputArea));

    expect(html).toContain('Loading available models...');
    expect(html).toMatch(/<textarea[^>]*disabled=""/);
  });

  it('offers manual model selection after loading finishes without a chat model', () => {
    mockStore.state.modelsLoading = false;

    const html = renderToStaticMarkup(createElement(InputArea));

    expect(html).toContain('Pick a model first');
    expect(html).not.toMatch(/<textarea[^>]*disabled=""/);
  });
});
