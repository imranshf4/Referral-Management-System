
import { defineStore } from 'pinia';
import axios from 'axios';

export const useDashboardStore = defineStore('dashboard', {
  state: () => ({
    totalPending: 0,
    totalApproved: 0,
    totalRejected: 0,
    totalRewards: 0,
    referralProfile: {},
    loading: false,
  }),
  actions: {
    async getCardCalculation() {
      this.loading = true;
      try {
        const res = await axios.get('/api/dashboard/calculation');
        this.totalPending = res.data.totalPending;
        this.totalApproved = res.data.totalApproved;
        this.totalRejected = res.data.totalRejected;
        this.totalRewards = res.data.totalRewards;
        this.referralProfile = res.data.referralProfile;
      } finally {
        this.loading = false;
      }
    },
  }
});
