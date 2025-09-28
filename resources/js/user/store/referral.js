
import { defineStore } from 'pinia';
import axios from 'axios';

export const useReferralStore = defineStore('referral', {
  state: () => ({
    referrals: { data: [], current_page: 1, last_page: 1, per_page: 10, total: 0 },
    loading: false,
  }),
  actions: {
    async getReferralList(page = 1, perPage = 10) {
      this.loading = true;
      try {
        const res = await axios.get('/api/referral/list',{ params: { page, per_page: perPage } });
        this.referrals = res.data.referrals;
      } finally {
        this.loading = false;
      }
    },
  }
});
