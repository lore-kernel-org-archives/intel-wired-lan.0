Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33885606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 08:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=9rhVdtoW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CygMmuaq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 07C6380DC1;
	Thu, 10 Dec 2026 08:16:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ErEU8V3MrkkY; Thu, 10 Dec 2026 08:16:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 75B51810BA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796890607;
	b=emZkfCVha5l0vJLA9U6ZdoA76nTHjRlMh/DU1FzwYIRjO50VIpX7wGto6NnHSyMtfWzF
	 B0Shbalt5eHwiVjp3M312qEKWAcbz2Y3X/xAY+QCqwHvOiqCdRH8nxKKGqX8diqyUBURJ
	 3wRZIMlRciJkxx/zMuIS4IF2vb/wRwV33e9hv63EKVJ6wJUeZbHGcSoIZDbO6vAL5q+Vl
	 CCsk0As5x4eX4RwiUljtifGdHCt6hWAkUiD+SukRDv4bykFDR2FTKpGTOeyQUBaLmS0xs
	 mdiDEMXDuVSX5M6AnOPH5ks3xmW2/ycOcSZuQHuvmBK/oESd5DyCR1GXc1NoTS4NljQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796890607;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Cc:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=bpLK1igIZH7fYUUa5L3YqSNOMICI/fJloeM6L6Iys6A=;
	b=ZCD3wCSdnZWTTSZyPdKb5gpaLzH8W4oB6ojJjvG2Gm5MS+yBJtQkBYC4MqD07IG/S6mf
	 zVH1dvQx3f0qebd/s8ltkkv/PU2E4RRfMYkZveDU/+Vbe2CnnJ0gtcFBPErH4YH152LFg
	 kjeM7EhY0nsi5srhKvqv20XXrggmK+ALE9LAVXM2wT0u3jTZKjw+Yq1MteZf2fwlIDfmY
	 RQ4IsMs17MWFsUhqRy5siYcO6i/o/8Vtborp5Iow7eOlQFLM/RGCTZ4BUuyxL7TBpvCyM
	 /9a5WvR1ix3guOT791/OXK2c4ZLCOp8vF2SxBmMIT4kdMjPJbBzzURZMETOZCV9Nuyw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CygMmuaq;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796890607;
	bh=bpLK1igIZH7fYUUa5L3YqSNOMICI/fJloeM6L6Iys6A=;
	h=From:To:Subject:Date:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=9rhVdtoWE+iyKU7TahqKk3ZL/6S/aHGqhWe7Jeu3/PPCj1n/rSbC55uc7kt9hQFck
	 qr2gTCWTHNonpgH9tcn8+Gdd49zRQulE4R6yeWC8esAwp4OalysUtloEYDLpnOGlYl
	 Kd8IrYqzU+L6SIXArom6N3fUjUbOGQ+IDP/P9esJNqZ5zNJJgXaPvgnQFwSrg+HV/p
	 i4dC7sxr0dZxHC8nIWYnsI4voOkNm9XLN2XSD+oSB+QainIb9GOz0vGn9s4YyE8vDF
	 Y947rFKnO5Suwt0U9gHq1PRXq4f4mz/ICWD6VOfi5BjZlOOJl7mCCp6x4jQYq3adnx
	 kNIEyr2vsMP+g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 75B51810BA;
	Thu, 10 Dec 2026 08:16:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B12261BF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 08:16:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A2734810BA
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 08:16:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aATGLI7wXG84 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 08:16:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B136D80DC1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::633"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::633; helo=mail-ej1-x633.google.com;
 envelope-from=cldlss@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=CygMmuaq
Received: from mail-ej1-x633.google.com (mail-ej1-x633.google.com
 [IPv6:2a00:1450:4864:20::633])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B136D80DC1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 08:16:42 +0000 (UTC)
Received: by mail-ej1-x633.google.com with SMTP id
 a640c23a62f3a-c50aaad19fbso200981166b.0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 00:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796890600; x=1797495400; darn=lists.osuosl.org;
 h=cc:content-transfer-encoding:content-type:mime-version:message-id
 :date:subject:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=bpLK1igIZH7fYUUa5L3YqSNOMICI/fJloeM6L6Iys6A=;
 b=CygMmuaqrMcLTyXe+SwyWq9AzI6Lho3mhysoibpjsUQvSt+d2cU7LJekZ/VTd2NDpX
 1arj5huOEsnioEhabKyTsVvEtUqz5P59y5ouSrQOQcPW+GZM0E1Hk+jkfe54mUFbEALk
 26cAD+QAZy9UZm/CwiMydSYR7CUNt4eXzH4OiJASYM9+frlq2u7lbNrJP0RdFTL9T3DD
 9By/auynC+qNrSF9VBB7/KeoEWXXfd6beE4R1EAF/DJuR5efUOt53ZFA2QX8RVjmMTea
 eA05Zn3/H3L1FxfobPw5q60+PxzurqTl1HlJ1n3z6Xa8M9W8/LGGY/fcJH+7rbFpQ296
 qX6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796890600; x=1797495400;
 h=cc:content-transfer-encoding:content-type:mime-version:message-id
 :date:subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=bpLK1igIZH7fYUUa5L3YqSNOMICI/fJloeM6L6Iys6A=;
 b=TSixRQBVfgGKhbwS6X/H60uGkNHdkzwxJhK9cHPn/lS+x76sc9Pm2vQMM/fBg1oSSm
 GX6cmB/1PgoQaSb4iJ1DE88pXrGJZOawtxHAVIO+XY2ZZFkheq9vbzIvNUcF5LCBXxG2
 +dujy+V28Zfd4bTQjs7vdZWrEPd8gEvFwDXEZw3oZIn5ZIyBiT5XMuQejZM58oRTJPQW
 d3EvqpRRW3DxLuP539RvzX96t/XWSoX0gjXeAZ1C7iASvOqrjJTiGE/c+3nlj96TwGQG
 98tz2vzOkIi6+d3D85aLkaBbnWCHcPXgqFsPyPfohmE/WJ1x+ofaQlB05xYF+TTQ5Xa1
 qpxA==
X-Gm-Message-State: AB4q+uFpONXYryMf9riHzRXNMJ9yHGtjmUpzSLCXQfN1Aws4gNb13krO
 jGgEHqnj7nK4GVPnCv5ReWFI8+FovFnchiyJ/htl7bxPN2wto4UwBQJB
X-Gm-Gg: AZFdTZdDjnfTLoIuRas56gqArhkMmCPvwh5HfbJp/dC5wE2nn2AurJFexgncTmrlt6Z
 hUFLNOrkk11uslnFWwmbAULU34I3c6Jy7NBp/n4tDrx1jy8xve0l5gHk3X0VFtchi1K7CX4f654
 iLoVRr9oGwGUOinA5W+glW8m9kx+0GTMzDW1nVQgFVlX+Lf9rpog/K4bmtUFrVjS0rq60+PgYEn
 87TFcaPQxnvcDidguuEnnJkLvIWo0j3JCOEMg50+YF051W5LRo8RcZ0nP+qEQ+sQ0T4F32NrH/D
 6fVUx5b++fe+2qLVDuRplopZGu8hN1oSN6jJOstxNMPsLSIJ0LB/+8gF9/8MV6yrZcySmPzBuJ+
 qk+Q210O6oquXsulC151xpd1f3iJoj8cnhNTBCYjTQTgfs+3P+RfoPDAmErumd/rjxOYqod62Sq
 I90nDLnZLhkWdQOoxvaD1pMmOISG0YFOWX95EkBybj3C3lP6vg0Ssz8HWAoLoMU+kRype+ETyGi
 gDFvHIszaeXgsBmr6GJWioNNXTD8l9leXZ/OIGHwVaSkZf7hEYpWN9zeTtCXhWJLA7sG5noCvQi
 ff4DOEv0qf291etiIl3a3C2V7mdze2VmPv3FE/j3ow==
X-Received: by 2002:a17:907:608:b0:c54:e209:58bd with SMTP id
 a640c23a62f3a-c55965a2e54mr303172566b.48.1796890600071; 
 Thu, 10 Dec 2026 00:16:40 -0800 (PST)
Received: from gmail.com ([79.137.174.228]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597bc7a18sm164310166b.29.2026.12.10.00.16.37
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 00:16:39 -0800 (PST)
From: Alexander Lopintsev <cldlss@gmail.com>
To: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com
Subject: [PATCH net v4] iavf: restore queues after failed VF reset
Date: Thu, 10 Dec 2026 11:16:29 +0300
Message-ID: <179689058943.98344.10263372273141815599.iavf-v4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, marcin.szycik@linux.intel.com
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If Admin Queue initialization fails during a VF reset, iavf_disable_vf()
frees the queues and lets the watchdog retry initialization. The
registered netdev can retain IFF_UP while the adapter reaches
__IAVF_DOWN. The finish-config worker updates the queue counts, leaving
the data queues stopped and traffic blocked until a manual down/up.

Share the queue-start sequence with ndo_open and run it from finish
config for a registered, administratively up VF. Take RTNL before the
netdev lock and wait for VF resource and extended-capability
negotiation. Skip detached devices, removal and pending resets. Allow
statistics requests through the recovery gates.

Leave failed queue starts DOWN and retry through the watchdog, including
starts skipped before resume attaches the netdev. Publish the resume
reset intent under RTNL and the netdev lock. After an automatic
queue-start failure, have both the watchdog and finish-config worker
check the same two-second deadline. Keep retries independent of
statistics wakeups and rate-limit the queue restart error message.

Reconcile the current primary and UC/MC filters before allocating queue
resources. Refresh retained primary types, preserve pending deletes and
replay pending additions. Replaying only pending entries avoids the ICE
PF's quota check on redundant additions. Restore locally unsent entries
and rearm the AQ ADD flag only when an eligible filter from the failed
batch is restored. Skip pending deletes and tentative primary changes
that ndo_set_mac rolls back. This keeps single and final batches pending
after a local send failure. Rate-limit the ADD send error message.

Bind each traffic vector's NAPI to its IRQ after request_irq() succeeds
so retries restore the notifier. Detach NAPI before freeing an acquired
IRQ. Leave partial unwind to the request helper and skip unused vectors
during that unwind. Keep address-list locking out of early probe
failures and propagate MAC preparation errors.

The failure was observed in an SR-IOV guest. A lab-only, one-shot
failure of post-reset iavf_init_adminq() reproduces the missing queue
restart. The original PF reset trigger is unknown.

Developed with AI assistance (Codex).

Fixes: d916d273041b ("Revert "iavf: Do not restart Tx queues after reset task failure"")
Signed-off-by: Alexander Lopintsev <cldlss@gmail.com>
---
Changes since v3:
- Bind NAPI to a traffic IRQ after request_irq() succeeds. Keep detach
  before free_irq() so retry and close/open restore the affinity
  notifier.
- Wait at least two seconds after a failed automatic queue start before
  attempting another. The watchdog and finish-config check the same
  deadline under the netdev lock, even when statistics wake the
  watchdog early.
- Rearm the AQ ADD flag only when restoring an eligible entry from a
  locally failed send. This also covers a single batch or the last
  batch, where the flag was cleared before the send.
- Wrap new lines to fit the 80-column checkpatch limit.

Changes carried forward from v3:
- Wait for VF resource and extended-capability negotiation. Preserve
  pending primary and UC/MC additions and deletes without replaying
  acknowledged filters.
- Keep partial IRQ unwind in the request helper and publish resume
  reset intent under RTNL and the netdev lock.

Validation:
- All 104 source-extracted upstream cases and 34 Ubuntu-backport cases
  passed with ASan/UBSan and userspace stubs.
- iavf-only allmodconfig and allyesconfig builds passed with GCC 13.4,
  W=1 and -Werror for changed C files, with no driver warnings. The
  native v4 kernel was neither fully relinked nor booted.
- In an SR-IOV guest running an Ubuntu 7.0.0-38-generic backport, a
  one-shot post-reset iavf_init_adminq() failure (-53) left the
  baseline without carrier for 30 seconds with IFF_UP still set. v4
  recovered carrier and IPv6 with IFF_UP preserved. Ordinary ring
  resize resets passed on both. The backport retains its older
  asynchronous primary-MAC path. The A/B covers the Admin Queue
  initialization failure. IRQ and ADD failures were covered by the
  source-extracted cases.
- A follow-up 15 hours and 11 minutes after the A/B found the same
  clean module loaded, carrier up, traffic counters increasing, zero
  error/drop counters, the same boot ID and no matching new kernel
  journal entries. This was a snapshot and journal check.

Patch and validation:
https://github.com/alopintsev/iavf-recovery/tree/main/patches/v4
https://github.com/alopintsev/iavf-recovery/blob/main/docs/validation-v4.md

 drivers/net/ethernet/intel/iavf/iavf.h        |   2 +
 drivers/net/ethernet/intel/iavf/iavf_main.c   | 243 ++++++++++++++----
 .../net/ethernet/intel/iavf/iavf_virtchnl.c   |  32 ++-
 3 files changed, 220 insertions(+), 57 deletions(-)

diff --git a/drivers/net/ethernet/intel/iavf/iavf.h b/drivers/net/ethernet/intel/iavf/iavf.h
index 8c45536fd502..cd111385dc38 100644
--- a/drivers/net/ethernet/intel/iavf/iavf.h
+++ b/drivers/net/ethernet/intel/iavf/iavf.h
@@ -391,6 +391,8 @@ struct iavf_adapter {
 	unsigned long crit_section;
 
 	struct delayed_work watchdog_task;
+	unsigned long queue_recovery_retry;
+	bool queue_recovery_failed;
 	bool link_up;
 	enum virtchnl_link_speed link_speed;
 	/* This is only populated if the VIRTCHNL_VF_CAP_ADV_LINK_SPEED is set
diff --git a/drivers/net/ethernet/intel/iavf/iavf_main.c b/drivers/net/ethernet/intel/iavf/iavf_main.c
index 4de3ea8525b3..260569ac7809 100644
--- a/drivers/net/ethernet/intel/iavf/iavf_main.c
+++ b/drivers/net/ethernet/intel/iavf/iavf_main.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 /* Copyright(c) 2013 - 2018 Intel Corporation. */
 
+#include <linux/net.h>
 #include <linux/net/intel/libie/rx.h>
 #include <net/netdev_lock.h>
 
@@ -14,6 +15,7 @@
 #define CREATE_TRACE_POINTS
 #include "iavf_trace.h"
 
+static int iavf_start_queues(struct iavf_adapter *adapter, bool reinit);
 static int iavf_setup_all_tx_resources(struct iavf_adapter *adapter);
 static int iavf_setup_all_rx_resources(struct iavf_adapter *adapter);
 static int iavf_close(struct net_device *netdev);
@@ -551,6 +553,7 @@ iavf_request_traffic_irqs(struct iavf_adapter *adapter, char *basename)
 				 "Request_irq failed, error: %d\n", err);
 			goto free_queue_irqs;
 		}
+		netif_napi_set_irq_locked(&q_vector->napi, irq_num);
 	}
 
 	return 0;
@@ -558,6 +561,10 @@ iavf_request_traffic_irqs(struct iavf_adapter *adapter, char *basename)
 free_queue_irqs:
 	while (vector) {
 		vector--;
+		if (!adapter->q_vectors[vector].tx.ring &&
+		    !adapter->q_vectors[vector].rx.ring)
+			continue;
+		netif_napi_set_irq_locked(&adapter->q_vectors[vector].napi, -1);
 		irq_num = adapter->msix_entries[vector + NONQ_VECS].vector;
 		free_irq(irq_num, &adapter->q_vectors[vector]);
 	}
@@ -1311,6 +1318,79 @@ static void iavf_clear_mac_filters(struct iavf_adapter *adapter)
 	spin_unlock_bh(&adapter->mac_vlan_list_lock);
 }
 
+/* Reconcile the current address set without losing pending PF updates. */
+static int iavf_reinit_mac_filters(struct iavf_adapter *adapter)
+{
+	struct net_device *netdev = adapter->netdev;
+	struct iavf_mac_filter *f, *ftmp;
+	struct netdev_hw_addr *ha;
+	int err;
+
+	netdev_assert_locked(netdev);
+
+	netif_addr_lock_bh(netdev);
+	spin_lock_bh(&adapter->mac_vlan_list_lock);
+	__dev_uc_unsync(netdev, NULL);
+	__dev_mc_unsync(netdev, NULL);
+
+	/* Classify existing entries before any allocation can fail. */
+	list_for_each_entry(f, &adapter->mac_filter_list, list) {
+		f->is_primary =
+			ether_addr_equal(f->macaddr, adapter->hw.mac.addr);
+		f->remove = !f->is_primary;
+	}
+	netdev_for_each_uc_addr(ha, netdev) {
+		f = iavf_find_filter(adapter, ha->addr);
+		if (f)
+			f->remove = false;
+	}
+	netdev_for_each_mc_addr(ha, netdev) {
+		f = iavf_find_filter(adapter, ha->addr);
+		if (f)
+			f->remove = false;
+	}
+	list_for_each_entry_safe(f, ftmp, &adapter->mac_filter_list, list) {
+		if (!f->remove) {
+			/* Do not replay filters acknowledged by the PF. */
+			if (f->add || !f->add_handled) {
+				f->add = true;
+				f->add_handled = false;
+			}
+		} else if (f->add && f->is_new_mac && !f->add_handled) {
+			/* This stale address was never submitted to the PF. */
+			list_del(&f->list);
+			kfree(f);
+		} else {
+			/* Keep the DEL record without replaying a stale ADD. */
+			f->add = false;
+		}
+	}
+
+	if (!iavf_add_filter(adapter, adapter->hw.mac.addr)) {
+		err = -ENOMEM;
+		goto out;
+	}
+	err = __hw_addr_sync_dev(&netdev->uc, netdev, iavf_addr_sync,
+				 iavf_addr_unsync);
+	if (err)
+		goto out;
+	err = __hw_addr_sync_dev(&netdev->mc, netdev, iavf_addr_sync,
+				 iavf_addr_unsync);
+
+out:
+	/* Communication failure may have cleared the pending AQ requests. */
+	list_for_each_entry(f, &adapter->mac_filter_list, list) {
+		if (f->add)
+			adapter->aq_required |= IAVF_FLAG_AQ_ADD_MAC_FILTER;
+		if (f->remove)
+			adapter->aq_required |= IAVF_FLAG_AQ_DEL_MAC_FILTER;
+	}
+	spin_unlock_bh(&adapter->mac_vlan_list_lock);
+	netif_addr_unlock_bh(netdev);
+
+	return err;
+}
+
 /**
  * iavf_clear_cloud_filters - Remove cloud filters not sent to PF yet and
  * mark other to be removed.
@@ -1819,7 +1899,7 @@ static int iavf_init_rss(struct iavf_adapter *adapter)
  **/
 static int iavf_alloc_q_vectors(struct iavf_adapter *adapter)
 {
-	int q_idx = 0, num_q_vectors, irq_num;
+	int q_idx = 0, num_q_vectors;
 	struct iavf_q_vector *q_vector;
 
 	num_q_vectors = adapter->num_msix_vectors - NONQ_VECS;
@@ -1828,7 +1908,6 @@ static int iavf_alloc_q_vectors(struct iavf_adapter *adapter)
 		return -ENOMEM;
 
 	for (q_idx = 0; q_idx < num_q_vectors; q_idx++) {
-		irq_num = adapter->msix_entries[q_idx + NONQ_VECS].vector;
 		q_vector = &adapter->q_vectors[q_idx];
 		q_vector->adapter = adapter;
 		q_vector->vsi = &adapter->vsi;
@@ -1836,7 +1915,6 @@ static int iavf_alloc_q_vectors(struct iavf_adapter *adapter)
 		q_vector->reg_idx = q_idx;
 		netif_napi_add_config_locked(adapter->netdev, &q_vector->napi,
 					     iavf_napi_poll, q_idx);
-		netif_napi_set_irq_locked(&q_vector->napi, irq_num);
 	}
 
 	return 0;
@@ -1994,6 +2072,13 @@ err:
 	return err;
 }
 
+/* Caller holds the netdev lock, as does the recovery failure path. */
+static bool iavf_queue_recovery_ready(struct iavf_adapter *adapter)
+{
+	return !adapter->queue_recovery_failed ||
+	       time_after_eq(jiffies, adapter->queue_recovery_retry);
+}
+
 /**
  * iavf_finish_config - do all netdev work that needs RTNL
  * @work: our work_struct
@@ -2003,21 +2088,23 @@ err:
 static void iavf_finish_config(struct work_struct *work)
 {
 	struct iavf_adapter *adapter;
+	struct net_device *netdev;
 	bool netdev_released = false;
 	int pairs, err;
 
 	adapter = container_of(work, struct iavf_adapter, finish_config);
+	netdev = adapter->netdev;
 
 	/* Always take RTNL first to prevent circular lock dependency;
 	 * the dev->lock (== netdev lock) is needed to update the queue number.
 	 */
 	rtnl_lock();
-	netdev_lock(adapter->netdev);
+	netdev_lock(netdev);
 
 	if ((adapter->flags & IAVF_FLAG_SETUP_NETDEV_FEATURES) &&
-	    adapter->netdev->reg_state == NETREG_REGISTERED &&
+	    netdev->reg_state == NETREG_REGISTERED &&
 	    !test_bit(__IAVF_IN_REMOVE_TASK, &adapter->crit_section)) {
-		netdev_update_features(adapter->netdev);
+		netdev_update_features(netdev);
 		adapter->flags &= ~IAVF_FLAG_SETUP_NETDEV_FEATURES;
 	}
 
@@ -2027,33 +2114,56 @@ static void iavf_finish_config(struct work_struct *work)
 		 * state == __IAVF_DOWN
 		 */
 		pairs = adapter->num_active_queues;
-		netif_set_real_num_rx_queues(adapter->netdev, pairs);
-		netif_set_real_num_tx_queues(adapter->netdev, pairs);
+		netif_set_real_num_rx_queues(netdev, pairs);
+		netif_set_real_num_tx_queues(netdev, pairs);
 
-		if (adapter->netdev->reg_state != NETREG_REGISTERED) {
-			netdev_unlock(adapter->netdev);
+		if (netdev->reg_state != NETREG_REGISTERED) {
+			netdev_unlock(netdev);
 			netdev_released = true;
-			err = register_netdevice(adapter->netdev);
+			err = register_netdevice(netdev);
 			if (err) {
 				dev_err(&adapter->pdev->dev, "Unable to register netdev (%d)\n",
 					err);
 
 				/* go back and try again.*/
-				netdev_lock(adapter->netdev);
+				netdev_lock(netdev);
 				iavf_free_rss(adapter);
 				iavf_free_misc_irq(adapter);
 				iavf_reset_interrupt_capability(adapter);
 				iavf_change_state(adapter,
 						  __IAVF_INIT_CONFIG_ADAPTER);
-				netdev_unlock(adapter->netdev);
+				netdev_unlock(netdev);
 				goto out;
 			}
+		} else if ((netdev->flags & IFF_UP) &&
+			   netif_device_present(netdev) &&
+			   iavf_queue_recovery_ready(adapter) &&
+			   (adapter->current_op == VIRTCHNL_OP_UNKNOWN ||
+			    adapter->current_op == VIRTCHNL_OP_GET_STATS) &&
+			   !(adapter->aq_required & (IAVF_FLAG_AQ_GET_CONFIG |
+					    IAVF_FLAG_AQ_EXTENDED_CAPS)) &&
+			   !(adapter->flags & (IAVF_FLAG_PF_COMMS_FAILED |
+					       IAVF_FLAG_RESET_PENDING |
+					       IAVF_FLAG_RESET_NEEDED)) &&
+			   !test_bit(__IAVF_IN_REMOVE_TASK,
+				     &adapter->crit_section)) {
+			/* The netdev kept IFF_UP while the VF was down. */
+			adapter->flags |= IAVF_FLAG_QUEUES_DISABLED;
+			err = iavf_start_queues(adapter, true);
+			adapter->queue_recovery_failed = !!err;
+			if (err) {
+				adapter->queue_recovery_retry =
+					jiffies + msecs_to_jiffies(2000);
+				if (net_ratelimit())
+					netdev_err(netdev, "Failed to restart queues after VF reinitialization: %d\n",
+						   err);
+			}
 		}
 		break;
 	case __IAVF_RUNNING:
 		pairs = adapter->num_active_queues;
-		netif_set_real_num_rx_queues(adapter->netdev, pairs);
-		netif_set_real_num_tx_queues(adapter->netdev, pairs);
+		netif_set_real_num_rx_queues(netdev, pairs);
+		netif_set_real_num_tx_queues(netdev, pairs);
 		break;
 
 	default:
@@ -2062,7 +2172,7 @@ static void iavf_finish_config(struct work_struct *work)
 
 out:
 	if (!netdev_released)
-		netdev_unlock(adapter->netdev);
+		netdev_unlock(netdev);
 	rtnl_unlock();
 }
 
@@ -2856,6 +2966,7 @@ static void iavf_init_config_adapter(struct iavf_adapter *adapter)
 	if (netdev->features & NETIF_F_GRO)
 		dev_info(&pdev->dev, "GRO is enabled\n");
 
+	adapter->queue_recovery_failed = false;
 	iavf_change_state(adapter, __IAVF_DOWN);
 	set_bit(__IAVF_VSI_DOWN, adapter->vsi.state);
 
@@ -2901,6 +3012,7 @@ static const int IAVF_NO_RESCHED = -1;
 static int iavf_watchdog_step(struct iavf_adapter *adapter)
 {
 	struct iavf_hw *hw = &adapter->hw;
+	bool retry_add = false;
 	u32 reg_val;
 
 	netdev_assert_locked(adapter->netdev);
@@ -2974,6 +3086,18 @@ static int iavf_watchdog_step(struct iavf_adapter *adapter)
 	case __IAVF_RESETTING:
 		return 2000;
 	case __IAVF_DOWN:
+		/* Retry failed starts and starts skipped before attach. */
+		if (netif_running(adapter->netdev) &&
+		    netif_device_present(adapter->netdev) &&
+		    iavf_queue_recovery_ready(adapter) &&
+		    !(adapter->flags & (IAVF_FLAG_PF_COMMS_FAILED |
+				IAVF_FLAG_RESET_PENDING |
+				IAVF_FLAG_RESET_NEEDED)) &&
+		    (!adapter->current_op ||
+		     adapter->current_op == VIRTCHNL_OP_GET_STATS) &&
+		    !(adapter->aq_required & ~IAVF_FLAG_AQ_REQUEST_STATS))
+			iavf_schedule_finish_config(adapter);
+		fallthrough;
 	case __IAVF_DOWN_PENDING:
 	case __IAVF_TESTING:
 	case __IAVF_RUNNING:
@@ -2993,6 +3117,9 @@ static int iavf_watchdog_step(struct iavf_adapter *adapter)
 			if (ret && ret != -EOPNOTSUPP &&
 			    adapter->state == __IAVF_RUNNING)
 				iavf_request_stats(adapter);
+			retry_add = !ret && !adapter->current_op &&
+				    (adapter->aq_required &
+				     IAVF_FLAG_AQ_ADD_MAC_FILTER);
 		}
 		if (adapter->state == __IAVF_RUNNING)
 			iavf_detect_recover_hung(&adapter->vsi);
@@ -3011,7 +3138,7 @@ static int iavf_watchdog_step(struct iavf_adapter *adapter)
 		iavf_schedule_reset(adapter, IAVF_FLAG_RESET_PENDING);
 	}
 
-	return adapter->aq_required ? 20 : 2000;
+	return adapter->aq_required && !retry_add ? 20 : 2000;
 }
 
 static void iavf_watchdog_task(struct work_struct *work)
@@ -4472,37 +4599,17 @@ static void iavf_restore_fdir_filters(struct iavf_adapter *adapter)
 	spin_unlock_bh(&adapter->fdir_fltr_lock);
 }
 
-/**
- * iavf_open - Called when a network interface is made active
- * @netdev: network interface device structure
- *
- * Returns 0 on success, negative value on failure
- *
- * The open entry point is called when a network interface is made
- * active by the system (IFF_UP).  At this point all resources needed
- * for transmit and receive operations are allocated, the interrupt
- * handler is registered with the OS, the watchdog is started,
- * and the stack is notified that the interface is ready.
- **/
-static int iavf_open(struct net_device *netdev)
+static int iavf_start_queues(struct iavf_adapter *adapter, bool reinit)
 {
-	struct iavf_adapter *adapter = netdev_priv(netdev);
+	struct net_device *netdev = adapter->netdev;
 	int err;
 
 	netdev_assert_locked(netdev);
 
-	if (adapter->flags & IAVF_FLAG_PF_COMMS_FAILED) {
-		dev_err(&adapter->pdev->dev, "Unable to open device due to PF driver failure.\n");
-		return -EIO;
-	}
-
-	if (adapter->state != __IAVF_DOWN)
-		return -EBUSY;
-
-	if (adapter->state == __IAVF_RUNNING &&
-	    !test_bit(__IAVF_VSI_DOWN, adapter->vsi.state)) {
-		dev_dbg(&adapter->pdev->dev, "VF is already open.\n");
-		return 0;
+	if (reinit) {
+		err = iavf_reinit_mac_filters(adapter);
+		if (err)
+			return err;
 	}
 
 	/* allocate transmit descriptors */
@@ -4518,7 +4625,7 @@ static int iavf_open(struct net_device *netdev)
 	/* clear any pending interrupts, may auto mask */
 	err = iavf_request_traffic_irqs(adapter, netdev->name);
 	if (err)
-		goto err_req_irq;
+		goto err_setup_rx;
 
 	spin_lock_bh(&adapter->mac_vlan_list_lock);
 	iavf_add_filter(adapter, adapter->hw.mac.addr);
@@ -4532,11 +4639,9 @@ static int iavf_open(struct net_device *netdev)
 
 	iavf_irq_enable(adapter, true);
 
+	adapter->queue_recovery_failed = false;
 	return 0;
 
-err_req_irq:
-	iavf_down(adapter);
-	iavf_free_traffic_irqs(adapter);
 err_setup_rx:
 	iavf_free_all_rx_resources(adapter);
 err_setup_tx:
@@ -4545,6 +4650,35 @@ err_setup_tx:
 	return err;
 }
 
+/**
+ * iavf_open - Called when a network interface is made active
+ * @netdev: network interface device structure
+ *
+ * Returns 0 on success, negative value on failure
+ *
+ * The open entry point is called when a network interface is made
+ * active by the system (IFF_UP).  At this point all resources needed
+ * for transmit and receive operations are allocated, the interrupt
+ * handler is registered with the OS, the watchdog is started,
+ * and the stack is notified that the interface is ready.
+ **/
+static int iavf_open(struct net_device *netdev)
+{
+	struct iavf_adapter *adapter = netdev_priv(netdev);
+
+	netdev_assert_locked(netdev);
+
+	if (adapter->flags & IAVF_FLAG_PF_COMMS_FAILED) {
+		dev_err(&adapter->pdev->dev, "Unable to open device due to PF driver failure.\n");
+		return -EIO;
+	}
+
+	if (adapter->state != __IAVF_DOWN)
+		return -EBUSY;
+
+	return iavf_start_queues(adapter, false);
+}
+
 /**
  * iavf_close - Disables a network interface
  * @netdev: network interface device structure
@@ -5518,22 +5652,27 @@ static int iavf_resume(struct device *dev_d)
 	pci_set_master(pdev);
 
 	rtnl_lock();
+	netdev_lock(adapter->netdev);
 	err = iavf_set_interrupt_capability(adapter);
 	if (err) {
-		rtnl_unlock();
 		dev_err(&pdev->dev, "Cannot enable MSI-X interrupts.\n");
-		return err;
+		goto out;
 	}
 	err = iavf_request_misc_irq(adapter);
-	rtnl_unlock();
 	if (err) {
 		dev_err(&pdev->dev, "Cannot get interrupt vector.\n");
-		return err;
+		goto out;
 	}
 
+	/* Block finish_config until the resume reset has completed. */
+	adapter->flags |= IAVF_FLAG_RESET_PENDING;
 	queue_work(adapter->wq, &adapter->reset_task);
 
-	netif_device_attach(adapter->netdev);
+out:
+	netdev_unlock(adapter->netdev);
+	rtnl_unlock();
+	if (!err)
+		netif_device_attach(adapter->netdev);
 
 	return err;
 }
diff --git a/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c b/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c
index e6b7e8f82c7c..53c73da31aa2 100644
--- a/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c
+++ b/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c
@@ -578,7 +578,7 @@ int iavf_add_ether_addrs(struct iavf_adapter *adapter)
 	spin_lock_bh(&adapter->mac_vlan_list_lock);
 
 	list_for_each_entry(f, &adapter->mac_filter_list, list) {
-		if (f->add)
+		if (f->add && !f->remove)
 			count++;
 	}
 	if (!count) {
@@ -606,7 +606,7 @@ int iavf_add_ether_addrs(struct iavf_adapter *adapter)
 	veal->vsi_id = adapter->vsi_res->vsi_id;
 	veal->num_elements = count;
 	list_for_each_entry(f, &adapter->mac_filter_list, list) {
-		if (f->add) {
+		if (f->add && !f->remove) {
 			ether_addr_copy(veal->list[i].addr, f->macaddr);
 			iavf_set_mac_addr_type(&veal->list[i], f);
 			i++;
@@ -621,12 +621,34 @@ int iavf_add_ether_addrs(struct iavf_adapter *adapter)
 	spin_unlock_bh(&adapter->mac_vlan_list_lock);
 
 	ret = iavf_send_pf_msg(adapter, VIRTCHNL_OP_ADD_ETH_ADDR, (u8 *)veal, len);
-	kfree(veal);
 	if (ret) {
-		dev_err(&adapter->pdev->dev,
-			"Unable to send ADD_ETH_ADDR message to PF, error %d\n", ret);
+		/* Preserve the unsent batch for recovery retries. */
+		spin_lock_bh(&adapter->mac_vlan_list_lock);
+		list_for_each_entry(f, &adapter->mac_filter_list, list) {
+			if (f->remove)
+				continue;
+			/* ndo_set_mac rolls back failed primary changes. */
+			if (f->is_primary &&
+			    !ether_addr_equal(f->macaddr,
+					      adapter->netdev->dev_addr))
+				continue;
+			for (i = 0; i < count; i++) {
+				if (ether_addr_equal(f->macaddr,
+						     veal->list[i].addr)) {
+					f->add = true;
+					adapter->aq_required |=
+						IAVF_FLAG_AQ_ADD_MAC_FILTER;
+					break;
+				}
+			}
+		}
+		spin_unlock_bh(&adapter->mac_vlan_list_lock);
+		dev_err_ratelimited(&adapter->pdev->dev,
+				    "Unable to send ADD_ETH_ADDR message to PF, error %d\n",
+				    ret);
 		adapter->current_op = VIRTCHNL_OP_UNKNOWN;
 	}
+	kfree(veal);
 
 	return ret;
 }

base-commit: be528d59ee51e34b1df4fafee5b4cb871831223c
-- 
2.50.1 (Apple Git-155)

