Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A482A606A320
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 23:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=chYs4GDH;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G7BtPHhF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 87C7160AC3;
	Tue,  1 Dec 2026 23:58:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AcUAMoiKZS1Z; Tue,  1 Dec 2026 23:58:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 67EC660A94
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796169512;
	b=e5CXJzoTMY1l1AacK5/0WV+WLiEEPFgmePvGFg1sjgd7B7v9u0JFOkfrw6ZJwqV2ELcq
	 Q34ohhn81j4Wzm7OeO4EHzQct44UjW8dW7wXchPw334pZfhBP4KVF07GohAnLH8nQrp96
	 zFW3bhEIUQW+SPai5l9o2xlMMBEzg0VcTFUH5GKubvzaqmn+PySfGhGPB306pXehNKM7l
	 23Gavc1e9s8QFU7Sul94PghxV2J1/1gREwcXxgzNnyxWGUceRtxsIc163ic4wzYPyBU2R
	 hL+5aIM3j1cEExiB3k3aQlj0PN0VyeF0G5FWiHfFzPH7+IVjtLUo1MpMYCBLMpEIhTQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796169512;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=sBZ2jya5uIU/qTWbTGTadOZa2SzQEjMYmj6FEqhOMCI=;
	b=YfUGZuOyC7+H0FsIxZhY4uo8d9yHOXLKH5SSWfTcf+CeOh+NNnjcWGintvpkJlqAsagj
	 sR5Xu8qCHLfNnFwvLkd5WemmyzJEyIZlhQsPVbkQONsoSy/7fLJrVBQs2jWNFzbxKsP2H
	 Nalz28OXutwL6irPh8CD2KqIiHBdEWPp9pevFtoBgApt8zWt1Pr1MtBatISjappwqcLs8
	 hBZFVrC1gUDDXDyhY9cDz8Z+A8rrNpCzL7wkQeEIQ6T/W4wbofrTChc3KNcDV4Rb2aB8L
	 WeVd1tn04BUmpdw4P+sNrJosY9HNzroOtKQXVY1UB4mtyMlsqJ2PKj3VYs014p04Ozg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G7BtPHhF;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796169512;
	bh=sBZ2jya5uIU/qTWbTGTadOZa2SzQEjMYmj6FEqhOMCI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=chYs4GDHgByMgQh66cP5vlTGJELRq8woU20RRKf8KL3ez/7TAYbQQ8vpH6bpnjvat
	 NrfeQKB5+YyFa34IbO8pAXS9xFjNMP/O8yLC31xSJi+yu3G/N+Ahge3HpU6TNvEVtH
	 nFgj4ieHAjBFlX46GJSW0SijRgRJ6vE/WMEN63ayOlAU+Yo5o6aKviusilhfdtNzaQ
	 8LqOaDMYOqA2SG4Kgjd+o14ISWvzEyUX617aWEOHC1uTyGS29kGenndavoPvJYDouP
	 JfjkLgWPXL/usZ/Q8zO0ffwxkrdSUG2lZpMO5aUlQ7MgG1J6jpzU9N7nJt2xraUZ8L
	 UPFg4bKaEoH0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 67EC660A94;
	Tue,  1 Dec 2026 23:58:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 51458325
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 23:58:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 43A45607BE
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 23:58:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PVXQSf6qLV7F for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 23:58:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DA3B8606E9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=G7BtPHhF
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DA3B8606E9
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 23:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796169506; x=1827705506;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=sBZ2jya5uIU/qTWbTGTadOZa2SzQEjMYmj6FEqhOMCI=;
 b=G7BtPHhF/5Z+sMz8ptB78x7QdgSHlQuO/pyr2Znn0LzhDawRPgf451WC
 G35HNzSFT51LyfEniTQBGG46bGftlM3l/DApJHPTPLRJLv9Q8NFstsyUD
 UPMSPePNeFKCi3N4XWKPeg4N48R6YJjq1P/pPeK1+EYpNaWuxs79NNQpT
 sVvtHbj3w4T3DxtYvpPY4K9azoygl6r7nprTvCiMm5aserIw3OFhWCF/H
 aUoQvgzbBSlrz7YdfnakvqGQj6vOYLmMllsNlr1d0YP0C6BUvshfdyOjt
 lviDKNvP046ZkqgdJgBrf3ykRPYjX+uIjL1DPFIl+7ky3rKg5bZWBwG9A w==;
X-CSE-ConnectionGUID: sVULNADrT/SSw8XjIcOtzQ==
X-CSE-MsgGUID: cVOgKljoQ0WR6P/q64NoUg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5068566"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5068566"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 15:58:23 -0800
X-CSE-ConnectionGUID: hYCjm4hCQ7atqxF3Fvvrkg==
X-CSE-MsgGUID: mK2dmvjYRjaon7Ii7PBW1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13540903"
Received: from orcnseosdtjek.amr.corp.intel.com ([10.166.28.128])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 15:58:23 -0800
From: Jacob Keller <jacob.e.keller@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>,
 Sergey Temerkhanov <sergey.temerkhanov@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Przemyslaw Korba <przemyslaw.korba@intel.com>,
 Grzegorz Nitka <grzegorz.nitka@intel.com>,
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 Maciej Machnikowski <maciej.machnikowski@intel.com>
Cc: Jacob Keller <jacob.e.keller@intel.com>
Subject: [PATCH iwl-next 3/7] squash! ice: Protect the control PF pointer with
 RCU and a rwsem
Date: Tue,  1 Dec 2026 15:57:49 -0800
Message-ID: <20261201235753.553929-4-jacob.e.keller@intel.com>
X-Mailer: git-send-email 2.56.1.663.g77904e546de3
In-Reply-To: <20261201235753.553929-1-jacob.e.keller@intel.com>
References: <20261201235753.553929-1-jacob.e.keller@intel.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a squash/fixup for commit bc0832a2edf3 ("ice: Protect the control
PF pointer with RCU and a rwsem").

Instead of relying on a ctrl_pf_lock rwsem and regular RCU, it refactors
the fix to rely on the adapter->ptp_lock and SRCU for sleepable readers.

This solution is a bit more robust and avoids needing yet another lock, as
writers now just rely on the PTP lock while readers can either rely on the
lock or use SRCU for sleepable sections that only depend on access to the
pointer but not the rest of what the PTP mutex protects.

Signed-off-by: Jacob Keller <jacob.e.keller@intel.com>
---
 drivers/net/ethernet/intel/ice/ice.h         | 18 +++---
 drivers/net/ethernet/intel/ice/ice_adapter.h |  9 +--
 drivers/net/ethernet/intel/ice/ice_adapter.c | 10 +++-
 drivers/net/ethernet/intel/ice/ice_ptp.c     | 60 ++++++++++----------
 drivers/net/ethernet/intel/ice/ice_ptp_hw.c  | 11 +---
 drivers/net/ethernet/intel/ice/ice_txclk.c   | 12 ++--
 6 files changed, 57 insertions(+), 63 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
index ea86bc0cec61..05f8d2eea5b7 100644
--- a/drivers/net/ethernet/intel/ice/ice.h
+++ b/drivers/net/ethernet/intel/ice/ice.h
@@ -1153,8 +1153,8 @@ static inline bool ice_pf_src_tmr_owned(struct ice_pf *pf)
  * ice_get_primary_hw - Get pointer to primary ice_hw structure
  * @pf: pointer to PF structure
  *
- * The function must be called from an RCU read-side critical section or
- * while holding adapter->ctrl_pf_lock.
+ * The function must be called from an SRCU read-side critical section or
+ * while holding adapter->ptp_lock.
  * hw is embedded in struct ice_pf, so either mechanism protects its lifetime.
  *
  * Return: A pointer to ice_hw structure with access to timesync
@@ -1164,8 +1164,9 @@ static inline struct ice_hw *ice_get_primary_hw(struct ice_pf *pf)
 {
 	struct ice_pf *ctrl_pf;
 
-	ctrl_pf = rcu_dereference_check(pf->adapter->ctrl_pf,
-					lockdep_is_held(&pf->adapter->ctrl_pf_lock));
+	ctrl_pf = srcu_dereference_check(pf->adapter->ctrl_pf,
+					 &pf->adapter->srcu,
+					 lockdep_is_held(&pf->adapter->ptp_lock));
 
 	if (!ctrl_pf)
 		return &pf->hw;
@@ -1181,8 +1182,8 @@ static inline struct ice_hw *ice_get_primary_hw(struct ice_pf *pf)
  * Only the control PF is allowed to perform certain operations on the
  * PTP clock such as adjusting the time or configuring the pins.
  *
- * This function must be called from an RCU read-side critical section or
- * while holding adapter->ctrl_pf_lock.
+ * This function must be called from an SRCU read-side critical section or
+ * while holding adapter->ptp_lock.
  *
  * Return: A pointer to ice_pf structure which is Control PF,
  * NULL if it's not initialized yet.
@@ -1190,8 +1191,9 @@ static inline struct ice_hw *ice_get_primary_hw(struct ice_pf *pf)
 static inline struct ice_pf *ice_get_ctrl_pf(struct ice_pf *pf)
 {
 	return !pf->adapter ? NULL :
-		rcu_dereference_check(pf->adapter->ctrl_pf,
-				      lockdep_is_held(&pf->adapter->ctrl_pf_lock));
+		srcu_dereference_check(pf->adapter->ctrl_pf,
+				       &pf->adapter->srcu,
+				       lockdep_is_held(&pf->adapter->ptp_lock));
 }
 
 /* Shorthand to access the adapter->ptp_lock from the HW pointer */
diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.h b/drivers/net/ethernet/intel/ice/ice_adapter.h
index 660649f78439..c152e581aa01 100644
--- a/drivers/net/ethernet/intel/ice/ice_adapter.h
+++ b/drivers/net/ethernet/intel/ice/ice_adapter.h
@@ -6,7 +6,6 @@
 
 #include <linux/types.h>
 #include <linux/mutex.h>
-#include <linux/rwsem.h>
 #include <linux/srcu.h>
 #include <linux/spinlock_types.h>
 
@@ -22,22 +21,21 @@ struct ice_pf;
  *
  * This structure contains data used to maintain a list of adapter ports.
  * Writers modifying the list *must* acquire the lock, and use SRCU safe list
- * operations. Readers should use srcu_read_lock() on the provided domain.
+ * operations. Readers should use srcu_read_lock() on the adapter SRCU domain.
  *
  * @list: list of ports
  * @lock: protect write access to the list
- * @srcu: Sleepable RCU domain for this adapter
  */
 struct ice_port_list {
 	struct list_head list;
 	/* To synchronize write operations on the port list */
 	spinlock_t lock;
-	struct srcu_struct srcu;
 };
 
 /**
  * struct ice_adapter - PCI adapter resources shared across PFs
  * @devlink: ice adapter's devlink (whole dev devlink)
+ * @srcu: Sleepable RCU domain for this adapter
  * @ptp_gltsyn_time_lock: Spinlock protecting access to the GLTSYN_TIME
  *                        register of the PTP clock.
  * @txq_ctx_lock: Spinlock protecting access to the GLCOMM_QTX_CNTX_CTL register
@@ -48,7 +46,6 @@ struct ice_port_list {
  * @ptp_lock: Protects driver PTP interactions including:
  *             - Protect access to the PTP Hardware Clock timer commands
  *             - Serialize PHY port start/stop sequence across adapter
- * @ctrl_pf_lock: Protect control PF lifetime for sleepable users
  * @ctrl_pf: Control PF of the adapter
  * @rebuild_lock: serialize PFR recovery across PFs of the same adapter
  * @ports: Ports list
@@ -56,6 +53,7 @@ struct ice_port_list {
 struct ice_adapter {
 	struct devlink *devlink;
 
+	struct srcu_struct srcu;
 	/* For access to the GLTSYN_TIME register */
 	spinlock_t ptp_gltsyn_time_lock;
 	/* For access to GLCOMM_QTX_CNTX_CTL register */
@@ -69,7 +67,6 @@ struct ice_adapter {
 
 	/* Protects access to the PTP Hardware Clock */
 	struct mutex ptp_lock;
-	struct rw_semaphore ctrl_pf_lock;
 	struct ice_pf __rcu *ctrl_pf;
 	struct ice_port_list ports;
 };
diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.c b/drivers/net/ethernet/intel/ice/ice_adapter.c
index 7f32c651b9e6..5abbc54ed72c 100644
--- a/drivers/net/ethernet/intel/ice/ice_adapter.c
+++ b/drivers/net/ethernet/intel/ice/ice_adapter.c
@@ -40,10 +40,15 @@ static int ice_adapter_init(void *priv, void *init_param)
 {
 	struct ice_adapter *adapter = priv;
 	struct devlink *devlink;
+	int err;
 
 	devlink = shd_priv_to_devlink(adapter);
 	adapter->devlink = devlink;
 
+	err = init_srcu_struct(&adapter->srcu);
+	if (err)
+		return err;
+
 	spin_lock_init(&adapter->ptp_gltsyn_time_lock);
 	spin_lock_init(&adapter->txq_ctx_lock);
 	for (int i = 0; i < ARRAY_SIZE(adapter->cpi_phy_lock); i++)
@@ -54,9 +59,8 @@ static int ice_adapter_init(void *priv, void *init_param)
 	spin_lock_init(&adapter->ports.lock);
 	INIT_LIST_HEAD(&adapter->ports.list);
 	mutex_init(&adapter->ptp_lock);
-	init_rwsem(&adapter->ctrl_pf_lock);
 
-	return init_srcu_struct(&adapter->ports.srcu);
+	return 0;
 }
 
 static void ice_adapter_fini(void *priv)
@@ -70,7 +74,7 @@ static void ice_adapter_fini(void *priv)
 	mutex_destroy(&adapter->rebuild_lock);
 	mutex_destroy(&adapter->ptp_lock);
 
-	cleanup_srcu_struct(&adapter->ports.srcu);
+	cleanup_srcu_struct(&adapter->srcu);
 }
 
 static const struct devlink_ops ice_adapter_devlink_ops = {
diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
index e2ead9dc827b..f1f8310497d6 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -70,8 +70,8 @@ static const struct ice_ptp_pin_desc ice_pin_desc_dpll[] = {
  * Only the control PF is allowed to perform certain operations on the
  * PTP clock such as adjusting the time or configuring the pins.
  *
- * This function must be called from an RCU read-side critical section or
- * while holding adapter->ctrl_pf_lock.
+ * This function must be called from an SRCU read-side critical section or
+ * while holding adapter->ptp_lock.
  *
  * Return: Pointer to the PTP structure of the control PF, or NULL if not found
  */
@@ -223,7 +223,7 @@ u64 ice_ptp_read_src_clk_reg(struct ice_pf *pf,
 	u32 hi, lo, lo2;
 	u8 tmr_idx;
 
-	scoped_guard(rcu) {
+	scoped_guard(srcu, &pf->adapter->srcu) {
 		if (!ice_is_primary(hw))
 			hw = ice_get_primary_hw(pf);
 
@@ -742,9 +742,9 @@ static void ice_ptp_tx_tstamp_owner(struct ice_pf *pf)
 	struct ice_ptp_port *port;
 	int srcu_idx;
 
-	srcu_idx = srcu_read_lock(&ports->srcu);
+	srcu_idx = srcu_read_lock(&pf->adapter->srcu);
 	list_for_each_entry_srcu(port, &ports->list, list_node,
-				 srcu_read_lock_held(&ports->srcu)) {
+				 srcu_read_lock_held(&pf->adapter->srcu)) {
 		struct ice_ptp_tx *tx = &port->tx;
 
 		if (!tx->init)
@@ -757,7 +757,7 @@ static void ice_ptp_tx_tstamp_owner(struct ice_pf *pf)
 
 		kref_put(&port->ref, ice_ptp_release_port_srcu);
 	}
-	srcu_read_unlock(&ports->srcu, srcu_idx);
+	srcu_read_unlock(&pf->adapter->srcu, srcu_idx);
 }
 
 /**
@@ -880,15 +880,15 @@ ice_ptp_flush_all_tx_tracker(struct ice_pf *pf)
 	struct ice_ptp_port *port;
 	int srcu_idx;
 
-	srcu_idx = srcu_read_lock(&ports->srcu);
+	srcu_idx = srcu_read_lock(&pf->adapter->srcu);
 	list_for_each_entry_srcu(port, &ports->list, list_node,
-				 srcu_read_lock_held(&ports->srcu)) {
+				 srcu_read_lock_held(&pf->adapter->srcu)) {
 		if (!kref_get_unless_zero(&port->ref))
 			continue;
 		ice_ptp_flush_tx_tracker(ptp_port_to_pf(port), &port->tx);
 		kref_put(&port->ref, ice_ptp_release_port_srcu);
 	}
-	srcu_read_unlock(&ports->srcu, srcu_idx);
+	srcu_read_unlock(&pf->adapter->srcu, srcu_idx);
 }
 
 /**
@@ -1551,9 +1551,9 @@ static void ice_ptp_restart_all_phy(struct ice_pf *pf)
 
 	lockdep_assert_held(ice_hw_to_ptp_lock(hw));
 
-	srcu_idx = srcu_read_lock(&ports->srcu);
+	srcu_idx = srcu_read_lock(&pf->adapter->srcu);
 	list_for_each_entry_srcu(port, &ports->list, list_node,
-				 srcu_read_lock_held(&ports->srcu)) {
+				 srcu_read_lock_held(&pf->adapter->srcu)) {
 		if (!kref_get_unless_zero(&port->ref))
 			continue;
 
@@ -1562,7 +1562,7 @@ static void ice_ptp_restart_all_phy(struct ice_pf *pf)
 
 		kref_put(&port->ref, ice_ptp_release_port_srcu);
 	}
-	srcu_read_unlock(&ports->srcu, srcu_idx);
+	srcu_read_unlock(&pf->adapter->srcu, srcu_idx);
 }
 
 /**
@@ -2829,9 +2829,9 @@ static bool ice_any_port_has_timestamps(struct ice_pf *pf, bool in_irq)
 	struct ice_ptp_port *port;
 	int srcu_idx;
 
-	srcu_idx = srcu_read_lock(&ports->srcu);
+	srcu_idx = srcu_read_lock(&pf->adapter->srcu);
 	list_for_each_entry_srcu(port, &ports->list, list_node,
-				 srcu_read_lock_held(&ports->srcu)) {
+				 srcu_read_lock_held(&pf->adapter->srcu)) {
 		if (!kref_get_unless_zero(&port->ref))
 			continue;
 
@@ -2843,7 +2843,7 @@ static bool ice_any_port_has_timestamps(struct ice_pf *pf, bool in_irq)
 		if (have_tstamps)
 			break;
 	}
-	srcu_read_unlock(&ports->srcu, srcu_idx);
+	srcu_read_unlock(&pf->adapter->srcu, srcu_idx);
 
 	return have_tstamps;
 }
@@ -3087,9 +3087,9 @@ static void ice_ptp_prepare_rebuild_sec(struct ice_pf *pf, bool rebuild,
 	struct ice_ptp_port *port;
 	int srcu_idx;
 
-	srcu_idx = srcu_read_lock(&ports->srcu);
+	srcu_idx = srcu_read_lock(&pf->adapter->srcu);
 	list_for_each_entry_srcu(port, &ports->list, list_node,
-				 srcu_read_lock_held(&ports->srcu)) {
+				 srcu_read_lock_held(&pf->adapter->srcu)) {
 		struct ice_pf *peer_pf = ptp_port_to_pf(port);
 
 		if (!kref_get_unless_zero(&port->ref))
@@ -3109,7 +3109,7 @@ static void ice_ptp_prepare_rebuild_sec(struct ice_pf *pf, bool rebuild,
 
 		kref_put(&port->ref, ice_ptp_release_port_srcu);
 	}
-	srcu_read_unlock(&ports->srcu, srcu_idx);
+	srcu_read_unlock(&pf->adapter->srcu, srcu_idx);
 }
 
 /**
@@ -3268,9 +3268,9 @@ void ice_ptp_rebuild(struct ice_pf *pf, enum ice_reset_req reset_type)
 
 static void ice_ptp_setup_adapter(struct ice_pf *pf)
 {
-	guard(rwsem_write)(&pf->adapter->ctrl_pf_lock);
-
-	rcu_assign_pointer(pf->adapter->ctrl_pf, pf);
+	scoped_guard(mutex, &pf->adapter->ptp_lock) {
+		rcu_assign_pointer(pf->adapter->ctrl_pf, pf);
+	}
 }
 
 static int ice_ptp_setup_pf(struct ice_pf *pf)
@@ -3278,7 +3278,7 @@ static int ice_ptp_setup_pf(struct ice_pf *pf)
 	struct ice_ptp *ptp = &pf->ptp;
 	struct ice_ptp *ctrl_ptp;
 
-	guard(rwsem_read)(&pf->adapter->ctrl_pf_lock);
+	guard(mutex)(&pf->adapter->ptp_lock);
 
 	ctrl_ptp = ice_get_ctrl_ptp(pf);
 	if (!ctrl_ptp) {
@@ -3333,7 +3333,7 @@ static void ice_ptp_cleanup_pf(struct ice_pf *pf)
 
 	wait_var_event(ref, !kref_read(ref));
 
-	synchronize_srcu(&ports->srcu);
+	synchronize_srcu(&pf->adapter->srcu);
 }
 
 /**
@@ -3348,15 +3348,15 @@ int ice_ptp_clock_index(struct ice_pf *pf)
 	struct ice_ptp *ctrl_ptp;
 	struct ptp_clock *clock;
 
-	guard(rcu)();
+	scoped_guard(srcu, &pf->adapter->srcu) {
+		ctrl_ptp = ice_get_ctrl_ptp(pf);
+		if (!ctrl_ptp)
+			return -1;
 
-	ctrl_ptp = ice_get_ctrl_ptp(pf);
-	if (!ctrl_ptp)
-		return -1;
+		clock = ctrl_ptp->clock;
 
-	clock = ctrl_ptp->clock;
-
-	return clock ? ptp_clock_index(clock) : -1;
+		return clock ? ptp_clock_index(clock) : -1;
+	}
 }
 
 /**
diff --git a/drivers/net/ethernet/intel/ice/ice_ptp_hw.c b/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
index 16ee3a8c339e..05b1c6e8cdf7 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
@@ -336,7 +336,7 @@ void ice_ptp_src_cmd(struct ice_hw *hw, enum ice_ptp_tmr_cmd cmd)
 	struct ice_pf *pf = container_of(hw, struct ice_pf, hw);
 	u32 cmd_val = ice_ptp_tmr_cmd_to_src_reg(hw, cmd);
 
-	guard(rcu)();
+	lockdep_assert_held(ice_hw_to_ptp_lock(hw));
 
 	if (!ice_is_primary(hw))
 		hw = ice_get_primary_hw(pf);
@@ -356,7 +356,7 @@ static void ice_ptp_exec_tmr_cmd(struct ice_hw *hw)
 {
 	struct ice_pf *pf = container_of(hw, struct ice_pf, hw);
 
-	guard(rcu)();
+	lockdep_assert_held(ice_hw_to_ptp_lock(hw));
 
 	if (!ice_is_primary(hw))
 		hw = ice_get_primary_hw(pf);
@@ -2019,8 +2019,6 @@ static int ice_read_phy_and_phc_time_eth56g(struct ice_hw *hw, u8 port,
 		zo = rd32(hw, GLTSYN_SHTIME_0(tmr_idx));
 		lo = rd32(hw, GLTSYN_SHTIME_L(tmr_idx));
 	} else {
-		guard(rcu)();
-
 		zo = rd32(ice_get_primary_hw(pf), GLTSYN_SHTIME_0(tmr_idx));
 		lo = rd32(ice_get_primary_hw(pf), GLTSYN_SHTIME_L(tmr_idx));
 	}
@@ -2195,13 +2193,8 @@ int ice_start_phy_timer_eth56g(struct ice_hw *hw, u8 port)
 		lo = rd32(hw, GLTSYN_INCVAL_L(tmr_idx));
 		hi = rd32(hw, GLTSYN_INCVAL_H(tmr_idx));
 	} else {
-		/* cleanup.h advises against mixing goto with scoped helpers,
-		 * and this function unwinds the PTP semaphore with goto below.
-		 */
-		rcu_read_lock();
 		lo = rd32(ice_get_primary_hw(pf), GLTSYN_INCVAL_L(tmr_idx));
 		hi = rd32(ice_get_primary_hw(pf), GLTSYN_INCVAL_H(tmr_idx));
-		rcu_read_unlock();
 	}
 	incval = (u64)hi << 32 | lo;
 
diff --git a/drivers/net/ethernet/intel/ice/ice_txclk.c b/drivers/net/ethernet/intel/ice/ice_txclk.c
index 7c667986d90c..8afe701afbae 100644
--- a/drivers/net/ethernet/intel/ice/ice_txclk.c
+++ b/drivers/net/ethernet/intel/ice/ice_txclk.c
@@ -41,7 +41,7 @@ ice_txclk_get_pin(struct ice_pf *pf, enum ice_e825c_ref_clk ref_clk)
 /**
  * ice_txclk_enable_peer - Enable required TX reference clock on peer PHY
  * @pf: pointer to the PF structure
- * @ctrl_pf: control PF protected by adapter->ctrl_pf_lock
+ * @ctrl_pf: control PF protected by adapter->srcu
  * @clk: TX reference clock that must be enabled
  *
  * Some TX reference clocks on E825-class devices (SyncE and EREF0) must
@@ -62,8 +62,6 @@ static int ice_txclk_enable_peer(struct ice_pf *pf, struct ice_pf *ctrl_pf,
 	u8 port_num, phy;
 	int err;
 
-	lockdep_assert_held(&pf->adapter->ctrl_pf_lock);
-
 	if (clk == ICE_REF_CLK_ENET)
 		return 0;
 
@@ -127,7 +125,7 @@ int ice_txclk_set_clk(struct ice_pf *pf, enum ice_e825c_ref_clk clk)
 	u8 port_num, phy;
 	int err;
 
-	guard(rwsem_read)(&pf->adapter->ctrl_pf_lock);
+	guard(srcu)(&pf->adapter->srcu);
 	ctrl_pf = ice_get_ctrl_pf(pf);
 
 	if (pf->ptp.port.tx_clk == clk)
@@ -227,10 +225,10 @@ void ice_txclk_update_and_notify(struct ice_pf *pf)
 	struct ice_hw *hw = &pf->hw;
 	enum ice_e825c_ref_clk clk;
 	bool notify_dpll = false;
-	int err;
+	int err, srcu_idx;
 	u8 phy;
 
-	down_read(&pf->adapter->ctrl_pf_lock);
+	srcu_idx = srcu_read_lock(&pf->adapter->srcu);
 	ctrl_pf = ice_get_ctrl_pf(pf);
 
 	phy = ptp_port->port_num / hw->ptp.ports_per_phy;
@@ -354,5 +352,5 @@ void ice_txclk_update_and_notify(struct ice_pf *pf)
 
 out:
 	up_read(&pf->dplls.txclk_notify_rwsem);
-	up_read(&pf->adapter->ctrl_pf_lock);
+	srcu_read_unlock(&pf->adapter->srcu, srcu_idx);
 }
-- 
2.56.1.663.g77904e546de3

