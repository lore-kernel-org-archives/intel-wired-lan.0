Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2335606A327
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 19:15:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Ax9JdFPY;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PYrP7Jov
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C1BF560DBF;
	Tue, 15 Dec 2026 19:15:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vj5J9vZZpJ_Q; Tue, 15 Dec 2026 19:15:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B6FC860DC4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797362143;
	b=GOEl/4nEFBnD121x5IbdRmBL3AEF8c0g9NN9T6FNU8o8rn2PhG+4dPBEAPtB+jOQvb2D
	 B3rknaCSN+sspWceZA7xUFiC5KPEGDrwPad/19iDkO/wtTjOwHJh7IcUIFaJuVNkGFWfI
	 1whwERRYtZWpcHy1cIrLNFaIi2BIfmVnuJijGvXQ+G62wnWmihr8C6yj+dbtTceaN+lz3
	 OBXM1po0tHLVOBUBssHjpKOMrV5SnWvGGQQMV4CHXxWMoYqos+upfcX3Lu4PuYZZFs1/J
	 emW9154x035KVBQVsEUWItI4z7H/kIu8Tt4G5ldjHDocMvsKTH+4uA/jeQLPOvkM8nQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797362143;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XBtO89NaNjL7GpjkczWzm6PD11gSnTLyTs08QCpBnOI=;
	b=UcDqsyLHrIxx25uyb3NEP+tlklhtQ3mNGUKjjNx9evJijm3mhSS2/WaRuipY/jA0baQg
	 OQ0csoC8UCWrkHl5T6e5q/JjmXxufqTg4qD2ulRIt/DlRF/ymWjmj9DB+UZfU1uQ3wR1d
	 QhQ8Pqu7vu7z++05CRavo2R6Ja/2xbX2G7MKi7NH0AjlCVl+r4ihXa3lwbTiyPYYIdoCx
	 qrReFMVtIQXdqOiEMhOZ8QvRiwavK3Wb6Lp54HQ8A0bPeDaTaV0E9Gzd/uocrzJrm+jBm
	 8Fs+zlUg+DzG7HrPzHLyXiuzjGzt9cOSqbIqj+4bKCUf0EezbxeyRKwOiFlATb0cy0A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797362143;
	bh=XBtO89NaNjL7GpjkczWzm6PD11gSnTLyTs08QCpBnOI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ax9JdFPY8Mg5WVpDrwUr6LWQqtq3BudbMQTyTi9vIm2a44wIGLvRZlJgk0FfNc66e
	 HVVcvTeR2DqpK99kM1HVrwsv+NPVxr+sm3VqFvDWPbUgNyRUs8yaXkn5aceRJqeqEQ
	 AjOV+gbQKGHUooyiztyghuovfbs+kidR+4mIaUNXxlkUbjpZo0z2Xpz4RXq95SGXPe
	 2mM9WwM4o6ae+tNI9/1Uj7J4YkW1y2zK9NABFja2CuIcGdqk8/8Kgu0g7+wjKXeV8f
	 w/3O8FrIpzShzRxJhC/5e+a1MesCOk0/Utv/39H12wJdKMDrJEhxUoHixacIajF1EV
	 vHEgU0OD8HDbw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B6FC860DC4;
	Tue, 15 Dec 2026 19:15:43 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C05EE105
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:15:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B23F2409A4
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:15:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X9tfs_M6Xqck for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 19:15:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9FB8F40652
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=198.175.65.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=198.175.65.15;
 helo=mgamail.intel.com; envelope-from=marcin.szycik@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=PYrP7Jov
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9FB8F40652
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:15:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797362140; x=1828898140;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=XBtO89NaNjL7GpjkczWzm6PD11gSnTLyTs08QCpBnOI=;
 b=PYrP7JovvTJjbrPAj6CRHtvR/dUGAb8W9UM/ykUZSFb4z7Nf1G919WVV
 tg8R9p54eQrZGhWoUJKD/5yaeH2JzD1TEYtDQ1s5atYlpFu176NmRffml
 XV3St7G3R2mCI7Db454/WTWp9uf4eLzZ8335uWqYv7nDbZd/c+B38rkOx
 xhswkHvrKtHIK+pTppTRUy0Bh1eO9SmvUM9qGXJh2iXv7bjOocpJFAgCc
 hvfUQgF1ETGIMp/GZMFMyjc8ZANtA4YgYsuhquv7bCjpzjji3MPmtZWJy
 lUQ7QSxRPGSZ+eM/Tacm8RZgjjvXO5WN3FF2UJCurVduf3PeGSPFOnou0 g==;
X-CSE-ConnectionGUID: FXqwwfNBQSyWEZ6+tqdWlA==
X-CSE-MsgGUID: xZRPfQj1QJufZOWrPs9DKw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6445657"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6445657"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 11:15:39 -0800
X-CSE-ConnectionGUID: lZpXGJrdTMeHJI8zEblnhQ==
X-CSE-MsgGUID: iX4nM7/nRti/eZ+xepvWFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17319085"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
 by fmviesa007.fm.intel.com with ESMTP; 15 Dec 2026 11:15:36 -0800
Received: from mystra-4.igk.intel.com (mystra-4.igk.intel.com [10.123.220.40])
 by irvmail002.ir.intel.com (Postfix) with ESMTP id DBE7332EB5;
 Tue, 15 Dec 2026 19:15:35 +0000 (GMT)
From: Marcin Szycik <marcin.szycik@linux.intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, Marcin Szycik <marcin.szycik@linux.intel.com>
Subject: [PATCH iwl-next v6 08/13] ice: use plain alloc/dealloc for
 ice_ntuple_fltr
Date: Tue, 15 Dec 2026 20:15:24 +0100
Message-ID: <20261215191529.23032-9-marcin.szycik@linux.intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215191529.23032-1-marcin.szycik@linux.intel.com>
References: <20261215191529.23032-1-marcin.szycik@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Change struct ice_ntuple_fltr allocation from devm_ to plain alloc,
since its lifetime is not tied to the device.

On device remove, the filters are freed via ice_deinit_features() ->
ice_deinit_fdir() -> ice_vsi_manage_fdir() -> ice_fdir_del_all_fltrs().
ice_deinit_features() skips that path when the PF is in Safe Mode.
The PF can enter Safe Mode at runtime, e.g. after a failed DDP package
reload during rebuild, so filters added earlier may still be on
hw->fdir_list_head. Add ice_fdir_free_sw_fltrs(), which clears
ICE_FLAG_FD_ENA and frees the SW filter list without touching HW,
dropping each filter from the ntuple filter counters, which persist
across a devlink reload. Before this change, devm freed those entries.

ice_deinit_features() runs before unregister_netdev(), so ethtool can
still re-enable ntuple and add a filter after the FDir teardown. Devres
used to free such filters as well. Call ice_fdir_free_sw_fltrs() in
ice_unload() and in the ice_load() error unwind, after
unregister_netdev() and ice_deinit_acl(). This also frees the filters
that ice_deinit_features() skipped in Safe Mode.

Since ice_fdir_free_sw_fltrs() takes hw->fdir_fltr_lock, and FDir init
is skipped in Safe Mode, move mutex_init()/mutex_destroy() of the lock
from ice_init_fdir()/ice_deinit_fdir() to ice_init_pf()/ice_deinit_pf(),
so it is valid for the whole PF lifetime, not only when FDir init
succeeded.

Devres also used to free the filters when the driver was unbound from a
PF that went into firmware recovery mode, where ice_remove() returns
early. Free the SW list there too, together with the ACL state
(ice_deinit_acl()), which is plainly allocated as well.

The lock does not exist on every teardown path: a PF probed directly in
recovery mode never ran ice_init_pf(), and after a failed devlink reinit
ice_deinit_pf() has already destroyed it (and the list was emptied
before that). Track the lock's lifetime with a new
ICE_FLAG_FDIR_LOCK_INITED flag, and only call ice_fdir_free_sw_fltrs()
from ice_remove()'s recovery-mode branch and ice_unload() when it is
set.

Re-check ICE_FLAG_FD_ENA in ice_add_ntuple_ethtool() after taking
hw->fdir_fltr_lock, so a concurrent add cannot insert a filter after the
sweep and leak it. Since ice_cfg_fdir_xtrct_seq() also runs under the
lock, after this re-check, it no longer programs an FDir profile after
the FDir teardown either.

Also move the "maximum number of flow director filters" check there,
after the re-check, so it does not walk hw->fdir_list_head while the
list is being freed. As a result, the input is now allocated and parsed
before -ENOSPC is returned.

Signed-off-by: Marcin Szycik <marcin.szycik@linux.intel.com>
---
 drivers/net/ethernet/intel/ice/ice.h          |  2 +
 .../ethernet/intel/ice/ice_ethtool_ntuple.c   | 57 +++++++++++++++----
 drivers/net/ethernet/intel/ice/ice_main.c     | 34 +++++++++--
 3 files changed, 77 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
index 4f35defed347..72ff6bba2a33 100644
--- a/drivers/net/ethernet/intel/ice/ice.h
+++ b/drivers/net/ethernet/intel/ice/ice.h
@@ -529,6 +529,7 @@ enum ice_pf_flags {
 	ICE_FLAG_GNSS,			/* GNSS successfully initialized */
 	ICE_FLAG_DPLL,			/* SyncE/PTP dplls initialized */
 	ICE_FLAG_LLDP_AQ_FLTR,
+	ICE_FLAG_FDIR_LOCK_INITED,	/* hw->fdir_fltr_lock is initialized */
 	ICE_PF_FLAGS_NBITS		/* must be last */
 };
 
@@ -1023,6 +1024,7 @@ int ice_init_rdma(struct ice_pf *pf);
 void ice_deinit_rdma(struct ice_pf *pf);
 bool ice_is_wol_supported(struct ice_hw *hw);
 void ice_fdir_del_all_fltrs(struct ice_vsi *vsi);
+void ice_fdir_free_sw_fltrs(struct ice_pf *pf);
 int
 ice_fdir_write_fltr(struct ice_pf *pf, struct ice_ntuple_fltr *input, bool add,
 		    bool is_tun);
diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
index 31c489ef5b9c..9e4dda3afb68 100644
--- a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
+++ b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
@@ -1772,10 +1772,35 @@ void ice_fdir_del_all_fltrs(struct ice_vsi *vsi)
 		ice_fdir_write_all_fltr(pf, f_rule, false);
 		ice_ntuple_update_cntrs(hw, f_rule, false);
 		list_del(&f_rule->fltr_node);
-		devm_kfree(ice_pf_to_dev(pf), f_rule);
+		kfree(f_rule);
 	}
 }
 
+/**
+ * ice_fdir_free_sw_fltrs - free SW list of ntuple filters without HW access
+ * @pf: PF structure
+ *
+ * Used on teardown when the regular FDir deinit is skipped (e.g. the PF
+ * entered Safe Mode after a failed package reload during rebuild).
+ *
+ * This function takes hw->fdir_fltr_lock itself; the caller must NOT
+ * already hold it.
+ */
+void ice_fdir_free_sw_fltrs(struct ice_pf *pf)
+{
+	struct ice_ntuple_fltr *f_rule, *tmp;
+	struct ice_hw *hw = &pf->hw;
+
+	mutex_lock(&hw->fdir_fltr_lock);
+	clear_bit(ICE_FLAG_FD_ENA, pf->flags);
+	list_for_each_entry_safe(f_rule, tmp, &hw->fdir_list_head, fltr_node) {
+		ice_ntuple_update_cntrs(hw, f_rule, false);
+		list_del(&f_rule->fltr_node);
+		kfree(f_rule);
+	}
+	mutex_unlock(&hw->fdir_fltr_lock);
+}
+
 /**
  * ice_vsi_manage_fdir - turn on/off flow director
  * @vsi: the VSI being changed
@@ -1878,7 +1903,7 @@ ice_ntuple_update_list_entry(struct ice_pf *pf, struct ice_ntuple_fltr *input,
 			 */
 			ice_fdir_do_rem_flow(pf, old_fltr->flow_type);
 		list_del(&old_fltr->fltr_node);
-		devm_kfree(ice_hw_to_dev(hw), old_fltr);
+		kfree(old_fltr);
 	}
 	if (!input)
 		return err;
@@ -2160,15 +2185,7 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 	if (!test_bit(ICE_FLAG_FD_ENA, pf->flags))
 		return -EOPNOTSUPP;
 
-	/* return error if not an update and no available filters */
-	fltrs_needed = ice_get_open_tunnel_port(hw, &tunnel_port, TNL_ALL) ? 2 : 1;
-	if (!ice_fdir_find_fltr_by_idx(hw, fsp->location) &&
-	    ice_fdir_num_avail_fltr(hw, pf->vsi[vsi->idx]) < fltrs_needed) {
-		dev_err(dev, "Failed to add filter. The maximum number of flow director filters has been reached.\n");
-		return -ENOSPC;
-	}
-
-	input = devm_kzalloc_obj(dev, *input);
+	input = kzalloc_obj(*input);
 	if (!input)
 		return -ENOMEM;
 
@@ -2177,6 +2194,22 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 		goto free_input;
 
 	mutex_lock(&hw->fdir_fltr_lock);
+	/* FDir may have been torn down since the unlocked check above */
+	if (!test_bit(ICE_FLAG_FD_ENA, pf->flags)) {
+		ret = -EOPNOTSUPP;
+		goto release_lock;
+	}
+
+	/* return error if not an update and no available filters */
+	fltrs_needed = ice_get_open_tunnel_port(hw, &tunnel_port, TNL_ALL) ?
+		       2 : 1;
+	if (!ice_fdir_find_fltr_by_idx(hw, fsp->location) &&
+	    ice_fdir_num_avail_fltr(hw, pf->vsi[vsi->idx]) < fltrs_needed) {
+		dev_err(dev, "Failed to add filter. The maximum number of flow director filters has been reached.\n");
+		ret = -ENOSPC;
+		goto release_lock;
+	}
+
 	if (ice_fdir_is_dup_fltr(hw, input)) {
 		ret = -EINVAL;
 		goto release_lock;
@@ -2216,7 +2249,7 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 	mutex_unlock(&hw->fdir_fltr_lock);
 free_input:
 	if (ret)
-		devm_kfree(dev, input);
+		kfree(input);
 
 	return ret;
 }
diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 14e0c4f9a6b8..cbdb73667be9 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -3894,6 +3894,8 @@ void ice_deinit_pf(struct ice_pf *pf)
 	mutex_destroy(&pf->sw_mutex);
 	mutex_destroy(&pf->avail_q_mutex);
 	mutex_destroy(&pf->vfs.table_lock);
+	clear_bit(ICE_FLAG_FDIR_LOCK_INITED, pf->flags);
+	mutex_destroy(&pf->hw.fdir_fltr_lock);
 
 	if (pf->avail_txqs) {
 		bitmap_free(pf->avail_txqs);
@@ -4001,6 +4003,9 @@ int ice_init_pf(struct ice_pf *pf)
 
 	mutex_init(&pf->avail_q_mutex);
 
+	mutex_init(&hw->fdir_fltr_lock);
+	set_bit(ICE_FLAG_FDIR_LOCK_INITED, pf->flags);
+
 	mutex_init(&pf->vfs.table_lock);
 	hash_init(pf->vfs.table);
 	if (ice_is_feature_supported(pf, ICE_F_MBX_LIMIT))
@@ -4496,8 +4501,6 @@ static int ice_init_fdir(struct ice_pf *pf)
 		goto err_vsi_open;
 	}
 
-	mutex_init(&pf->hw.fdir_fltr_lock);
-
 	err = ice_fdir_create_dflt_rules(pf);
 	if (err)
 		goto err_fdir_rule;
@@ -4529,8 +4532,6 @@ static void ice_deinit_fdir(struct ice_pf *pf)
 		pf->vsi[pf->ctrl_vsi_idx] = NULL;
 		pf->ctrl_vsi_idx = ICE_NO_VSI;
 	}
-
-	mutex_destroy(&(&pf->hw)->fdir_fltr_lock);
 }
 
 /**
@@ -4916,6 +4917,9 @@ static void ice_init_features(struct ice_pf *pf)
 
 static void ice_deinit_features(struct ice_pf *pf)
 {
+	/* In Safe Mode, ntuple filters added before the PF entered it are
+	 * freed by the caller after unregister_netdev(), together with ACL.
+	 */
 	if (ice_is_safe_mode(pf))
 		return;
 
@@ -5250,6 +5254,11 @@ int ice_load(struct ice_pf *pf)
 	 * ice_init_acl() did not run.
 	 */
 	ice_deinit_acl(pf);
+	/* Free the FDir filters ice_deinit_features() skipped in Safe Mode
+	 * and any ntuple filter that ethtool (rtnl) managed to add before
+	 * unregister_netdev().
+	 */
+	ice_fdir_free_sw_fltrs(pf);
 err_register_netdev:
 	ice_devlink_destroy_pf_port(pf);
 err_devlink_create_pf_port:
@@ -5282,6 +5291,13 @@ void ice_unload(struct ice_pf *pf)
 	 * initialized. No-op if ice_init_acl() did not run.
 	 */
 	ice_deinit_acl(pf);
+	/* Free the FDir filters ice_deinit_features() skipped in Safe Mode
+	 * and any ntuple filter that ethtool (rtnl) managed to add before
+	 * unregister_netdev(). Skip if a failed devlink reinit already
+	 * destroyed the lock; the filter list was emptied before that.
+	 */
+	if (test_bit(ICE_FLAG_FDIR_LOCK_INITED, pf->flags))
+		ice_fdir_free_sw_fltrs(pf);
 	ice_devlink_destroy_pf_port(pf);
 	ice_decfg_netdev(vsi);
 }
@@ -5540,6 +5556,16 @@ static void ice_remove(struct pci_dev *pdev)
 
 	if (ice_is_recovery_mode(&pf->hw)) {
 		ice_service_task_stop(pf);
+		/* A PF that loaded normally may have entered recovery mode
+		 * since; free its plainly-allocated ACL state and SW ntuple
+		 * filter list. Only if ice_init_pf() ran and initialized
+		 * hw->fdir_fltr_lock; a PF that probed directly in recovery
+		 * mode skipped it and has neither.
+		 */
+		if (test_bit(ICE_FLAG_FDIR_LOCK_INITED, pf->flags)) {
+			ice_deinit_acl(pf);
+			ice_fdir_free_sw_fltrs(pf);
+		}
 		scoped_guard(devl, priv_to_devlink(pf)) {
 			ice_deinit_devlink(pf);
 		}
-- 
2.56.1

