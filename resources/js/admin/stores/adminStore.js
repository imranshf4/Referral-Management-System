
import { defineStore } from 'pinia';
import axios from 'axios';

export const useAdminStore = defineStore('useAdminStore', {
  state: () => ({
    userList: { data: [], current_page: 1, last_page: 1, per_page: 30, total: 0 },
    referrals: { data: [], current_page: 1, last_page: 1, per_page: 10, total: 0 },
    loading: false,
  }),
  actions: {
    async getUserList(page = 1, perPage = 10) {
      this.loading = true;
      try {
        const res = await axios.get('/api/admin/user/list', { params: { page, per_page: perPage } });
        this.userList = res.data;
      } finally {
        this.loading = false;
      }
    },
    async getReferralList(page = 1, perPage = 10) {
      this.loading = true;
      try {
        const res = await axios.get('/api/admin/referral/list',{ params: { page, per_page: perPage } });
        this.referrals = res.data.referrals;
      } finally {
        this.loading = false;
      }
    },
    approvedReferral(id) {
      return axios.post(`/api/admin/referrals/${id}/approve`);
    },
    rejectedReferral(id) {
      return axios.post(`/api/admin/referrals/${id}/deny`);
    },
  }
});