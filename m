Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD615606A337
	for <intel-wired-lan@archiver.kernel.org>; Thu, 24 Dec 2026 06:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=cOD6NQF4;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OMEb2Rpt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8CF5481028;
	Thu, 24 Dec 2026 06:31:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y8JB4vKcUIPO; Thu, 24 Dec 2026 06:31:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 84CB280AD1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798093905;
	b=CYyidYJMvUasUATt3X8m/AqWEONZZcpKn6hFIuAkHeH3qNWeKqF/N8bJ1RR3jG8aq/ms
	 Y/m9HG4g02F7nCs4FXEJhkawkFjqkNVRn1n0nTQJXSoPGkkXbT+ep7f9BQHmWYPceaNk/
	 1WmAqXe6+05daIK0+FZz9SLJCWvkpoJLEFagC/Pp9qHOq01FhWo5uCWKRB2l0X1PHuMQX
	 WLpztmGIGcqwN4QtxZS6szZQOiHAUuPr7B5tcYOVYbse7iKxJa3vHddlfGi/pZZDCztyq
	 a77Gqjcy7+LaxhuP1je/Hp5+mGi+LBqSRMCjJ18re36ZFU8e9GJ6AsNuna/aHGVoWAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798093905;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=xigxNlJtq0cF6FcDU+Qc2nGeHqh98LZKZtt08BG7gAM=;
	b=GYNnBYLTI3ZuYmg+QadIF6OKYmx41CoA8AkVcaHOK01ea31pn7OnOI7OsLhA4+eLbf/f
	 84zVGPHyDl5zz8xMic29Ft44H0TdACM9CO2SGowUzAbYjZ7++8MbXqHa8DiapCdFAAMRa
	 k98Ck3lLexk/AaB+SSjh1YgtpWdpOTSOgfGKK7yWRErqUziBlqnfqJBqjfTRfmQIpvf89
	 mfnBGPMNBb9ixyDqoyUaAamcto7XT4Rq3JTq8riFGqU5u0QODHGofOl5ipXFgRayPre8L
	 c/MVlHdbsgTh8ebBRvX423AF2QHU2i+mG0xBTBaH0aFvxRiqVws9cj42u3b2bJAjWcg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798093905;
	bh=xigxNlJtq0cF6FcDU+Qc2nGeHqh98LZKZtt08BG7gAM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cOD6NQF40gBVjx4Y8fXMStLL29XzvCBNOqzd4Z191d5HGiSIAAVa/IwKb8nVkTFup
	 dwXqKCC6cltOLLq8jBzI56gZ4IPWm6Gu8QP54kj7Ql98sNwU34k+B8EjK6cWdXa0vR
	 J/xxbEcn4kd1snz00uLW4/m/GukRDP2Aa6N0dNuZ617hWCOt7+qU9zAOCIq8mbimkM
	 631WMZw4UoEEbCsn0yRyQ3ymONj27bo2KeNJeRwZSfCb1JmDSxoCvkrRsqUIArrfXI
	 YwXfXwDLq5zHw7Rvw6nYsfxPQsP8xfmnSwALn+jtM9yp/MjJV/eqbPiGbF1vfeCLvk
	 /qDfkdL/RD/yw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 84CB280AD1;
	Thu, 24 Dec 2026 06:31:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 38C7B6C
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 06:31:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1F9A360B71
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 06:31:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wMgQa-tEvbyh for <intel-wired-lan@lists.osuosl.org>;
 Thu, 24 Dec 2026 06:31:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2747A608F0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=chwee.lin.choong@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=OMEb2Rpt
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2747A608F0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 06:31:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798093903; x=1829629903;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=xigxNlJtq0cF6FcDU+Qc2nGeHqh98LZKZtt08BG7gAM=;
 b=OMEb2Rptk37sqdd/d1Bd4SiXC1rGxz4ufp1QICqnU4wBqFONgFC8LhtA
 jm+8eF2yzZR50cBqzF7yZNOxntttLapGnwQeDg4FEHwRaHE+fZFkmA23y
 CXNNUB9j6FRMJhlYB40XYaR4YLIvwk6pOVvAapclpVTqyv+t9LqaXqSYq
 sWOCQOLeTMfBJBojFr0VZIRxKJjECAEmt/WSVzJBf4tr+H8WKcq3T2orX
 tOCzRsRdHVyq1rTtQ7oOrp3YwF3z8rXK/r7vwpqB4Lzbne1hMCii0fX5h
 jkwgR6bjItteGJOhcqJYBFRjon+kCCVfuJOIb7MLeTzY3utgG/k5GQ12H Q==;
X-CSE-ConnectionGUID: pP/P+kC9TqqO1tP56oNoyg==
X-CSE-MsgGUID: Dxcdive6QyaNfC9YRQsMbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7210605"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7210605"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 22:31:42 -0800
X-CSE-ConnectionGUID: CZMu5d7ySZOOk8nPNa69PQ==
X-CSE-MsgGUID: YQ8xz9JTTU+QXnbtG13PCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="16629529"
Received: from p16hl02mmohdarb.png.intel.com ([10.107.255.50])
 by fmviesa001.fm.intel.com with ESMTP; 23 Dec 2026 22:31:39 -0800
From: Chwee-Lin Choong <chwee.lin.choong@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Richard Cochran <richardcochran@gmail.com>,
 Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH iwl-net 2/3] igc: return -EBUSY from getcrosststamp during a
 reset
Date: Thu, 24 Dec 2026 21:18:55 +0800
Message-Id: <20261224131856.2169324-3-chwee.lin.choong@intel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261224131856.2169324-1-chwee.lin.choong@intel.com>
References: <20261224131856.2169324-1-chwee.lin.choong@intel.com>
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,
	DATE_IN_FUTURE_06_12,DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,
	DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During an adapter reset, the driver stops PTM and reset_hw() clears
SYSTIM. Both stay invalid until igc_ptp_reset() restores them.

If PTP_SYS_OFFSET_PRECISE is called in this window, the PTM read times
out and returns -ETIMEDOUT. phc2sys then reports:

  phc2sys: ioctl PTP_SYS_OFFSET_PRECISE: Connection timed out

and exits. This happens on interface down/up and on link setting
changes with "ethtool -s".

Add the ptp_blocked flag. Set it when PTM is stopped and before
reset_hw(). Clear it in igc_ptp_reset() after the time is restored.
While it is set, getcrosststamp() returns -EBUSY, and phc2sys skips
the sample and continues:

  phc2sys: ioctl PTP_SYS_OFFSET_PRECISE: Device or resource busy

The flag is set and cleared with both ptm_lock and tmreg_lock held, so
it can be read under either lock. getcrosststamp() reads it under
ptm_lock. tmreg_lock lets the other PHC callbacks check it in the next
patch.

The flag also stays set while the device is runtime suspended, so
getcrosststamp() returns -EBUSY until the device resumes.

Tested on I226-LM with linuxptp v4.4 and runtime PM disabled, 9 runs of
interface down/up and "ethtool -s". Without this patch, phc2sys exited
in 7 runs. With it, phc2sys kept running in all 9 and logged -EBUSY
where it previously timed out.

Fixes: a90ec8483732 ("igc: Add support for PTP getcrosststamp()")
Signed-off-by: Chwee-Lin Choong <chwee.lin.choong@intel.com>
---
 drivers/net/ethernet/intel/igc/igc.h      |  5 ++++
 drivers/net/ethernet/intel/igc/igc_main.c |  1 +
 drivers/net/ethernet/intel/igc/igc_ptp.c  | 34 +++++++++++++++++++++++
 3 files changed, 40 insertions(+)

diff --git a/drivers/net/ethernet/intel/igc/igc.h b/drivers/net/ethernet/intel/igc/igc.h
index e427047df771..04dc0a3b79a1 100644
--- a/drivers/net/ethernet/intel/igc/igc.h
+++ b/drivers/net/ethernet/intel/igc/igc.h
@@ -331,6 +331,10 @@ struct igc_adapter {
 	struct system_time_snapshot snapshot;
 	clockid_t snapshot_clock_id;
 	struct mutex ptm_lock; /* Only allow one PTM transaction at a time */
+	/* PHC unusable; written under ptm_lock and tmreg_lock,
+	 * read under either
+	 */
+	bool ptp_blocked;
 
 	char fw_version[32];
 
@@ -776,6 +780,7 @@ int igc_enable_empty_addr_recv(struct igc_adapter *adapter);
 struct igc_ring *igc_get_tx_ring(struct igc_adapter *adapter, int cpu);
 void igc_flush_tx_descriptors(struct igc_ring *ring);
 void igc_ptp_init(struct igc_adapter *adapter);
+void igc_ptp_prepare_reset(struct igc_adapter *adapter);
 void igc_ptp_reset(struct igc_adapter *adapter);
 void igc_ptp_suspend(struct igc_adapter *adapter);
 void igc_ptp_stop(struct igc_adapter *adapter);
diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index 1fb5f3cbe93c..e0b5add374ea 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -102,6 +102,7 @@ void igc_reset(struct igc_adapter *adapter)
 	fc->send_xon = 1;
 	fc->current_mode = fc->requested_mode;
 
+	igc_ptp_prepare_reset(adapter);
 	hw->mac.ops.reset_hw(hw);
 
 	if (hw->mac.ops.init_hw(hw))
diff --git a/drivers/net/ethernet/intel/igc/igc_ptp.c b/drivers/net/ethernet/intel/igc/igc_ptp.c
index 986295323fb5..35eb30f2b4c8 100644
--- a/drivers/net/ethernet/intel/igc/igc_ptp.c
+++ b/drivers/net/ethernet/intel/igc/igc_ptp.c
@@ -1107,10 +1107,17 @@ static int igc_ptp_getcrosststamp(struct ptp_clock_info *ptp,
 	/* This blocks until any in progress PTM transactions complete */
 	mutex_lock(&adapter->ptm_lock);
 
+	/* Let the caller retry until igc_ptp_reset() has restored the PHC */
+	if (adapter->ptp_blocked) {
+		ret = -EBUSY;
+		goto unlock;
+	}
+
 	adapter->snapshot_clock_id = cts->clock_id;
 
 	ret = get_device_system_crosststamp(igc_phc_get_syncdevicetime,
 					    adapter, &adapter->snapshot, cts);
+unlock:
 	mutex_unlock(&adapter->ptm_lock);
 
 	return ret;
@@ -1256,6 +1263,7 @@ static void igc_ptp_time_restore(struct igc_adapter *adapter)
 static void igc_ptm_stop(struct igc_adapter *adapter)
 {
 	struct igc_hw *hw = &adapter->hw;
+	unsigned long flags;
 	u32 ctrl;
 
 	mutex_lock(&adapter->ptm_lock);
@@ -1263,6 +1271,10 @@ static void igc_ptm_stop(struct igc_adapter *adapter)
 	ctrl &= ~IGC_PTM_CTRL_EN;
 
 	wr32(IGC_PTM_CTRL, ctrl);
+	/* PTM stays off until igc_ptp_reset() re-enables it */
+	spin_lock_irqsave(&adapter->tmreg_lock, flags);
+	adapter->ptp_blocked = true;
+	spin_unlock_irqrestore(&adapter->tmreg_lock, flags);
 	mutex_unlock(&adapter->ptm_lock);
 }
 
@@ -1308,6 +1320,27 @@ void igc_ptp_stop(struct igc_adapter *adapter)
 	mutex_destroy(&adapter->ptm_lock);
 }
 
+/**
+ * igc_ptp_prepare_reset - Mark the PHC unusable before a device reset
+ * @adapter: Board private structure
+ *
+ * reset_hw() clears SYSTIM and stops PTM, so mark the PHC unusable until
+ * igc_ptp_reset() has restored them.
+ */
+void igc_ptp_prepare_reset(struct igc_adapter *adapter)
+{
+	unsigned long flags;
+
+	if (!(adapter->ptp_flags & IGC_PTP_ENABLED))
+		return;
+
+	mutex_lock(&adapter->ptm_lock);
+	spin_lock_irqsave(&adapter->tmreg_lock, flags);
+	adapter->ptp_blocked = true;
+	spin_unlock_irqrestore(&adapter->tmreg_lock, flags);
+	mutex_unlock(&adapter->ptm_lock);
+}
+
 /**
  * igc_ptp_reset - Re-enable the adapter for PTP following a reset.
  * @adapter: Board private structure.
@@ -1386,6 +1419,7 @@ void igc_ptp_reset(struct igc_adapter *adapter)
 				 ktime_to_ns(ktime_get_real()));
 	}
 out:
+	adapter->ptp_blocked = false;
 	spin_unlock_irqrestore(&adapter->tmreg_lock, flags);
 
 	mutex_unlock(&adapter->ptm_lock);
-- 
2.43.0

