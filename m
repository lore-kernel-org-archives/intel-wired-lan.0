Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 900AE606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 15:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=SKnnPL1b;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UyqvQF7P
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6FC5F40D03;
	Tue, 15 Dec 2026 15:06:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8oWpN3wX93KX; Tue, 15 Dec 2026 15:06:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 175A340C88
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797347217;
	b=X6HLjPoEzKiV1VDdNlUHoOuYqaRGaWvBO5Gwc5z3/vPmEozeFjLLqlQcGfvt7frA0MZQ
	 wQjyA2TcO3ozCovhiA+igbwV9cSw5K38IvbrNUuWceQAXr7fpDkw71YKtivuKW5WqSAYm
	 QQkFLjrgghqQvasrguwlXAhmxjXRFSlSHwlc6NhMxzpUl3bU3jpPVs4ZmYv32ufBOo7n6
	 RebAkF949FNsuY2oFMsrCtEj2I4zgmyTbrjvz66++0eIs/+O4tQEbjm3buZBoepYCSnls
	 4Y3EPu7rgsLfu+RDBkQJOcudCJUPfonPYNLR9QI8MJkLMvu2+yA84uSB4H1wyo9RFKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797347217;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=nofz481UpHuBTXmPm3Gjnhw3Xl8Zs+Vl64g6+DzC2vc=;
	b=eHAhFuM4E/eJhLoNZRkmeDE5jXa0RZ4k/suE37Ub4M41fS9EbbkY3qK348uG/7vs6aEO
	 /9bEGRthcIBIq9h/i20VcInmHgY667um2aCZSkyQyw9xgyy4ockAIyub1z5gShgqd6mJs
	 Zqle5g5EidyC3fzhoxs/vz9ObyYmDfY9i5fINEGV+EFLIB6vUilpLF5EzCR/G6PBUoUZF
	 2V8MP6cIxM4cwDZjyUPBNkTroZSnaS3W1pveV0fI2sg9KFmxgcxuvdVM6n306of2uY7vv
	 w2c2dlBlKJItNiwcc0ioykD1qnyISEiGp+MZomsUx72WGmyFCJEYoMEav/lZbEMAsXw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797347217;
	bh=nofz481UpHuBTXmPm3Gjnhw3Xl8Zs+Vl64g6+DzC2vc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SKnnPL1b/Cfbf3AQfTzFxEBYBDs5zhG/kpD1Apufsr2GiWhqfHiVwwCXT3EFW/k1Y
	 HQ54lUGHiqG9ftnJ1E5WNoslr7Mf62h8sQkmba8jCFU/2jFusX8Ut/nckF0/d1TLMQ
	 TzoXKm2Qxf01SYU70aKvycbK06Jmh+55TJhmQmRNHBJ1ZNwfWzdwDQADv8tqpImP5U
	 7dai51Puy8yz4ktlrZrAE70czvZA4zGxfxpnye1SMWeaVBnfKpAFMPtslvhqn7iRGC
	 fAb3u+4PspRvcAJppRdK8Dv9kzT6406YP+klJD+ZOq042krrjUD/6Jcu5F7TQrx93X
	 tf+xtsFDZ8XHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 175A340C88;
	Tue, 15 Dec 2026 15:06:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 73117F3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:06:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 71364608BF
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:06:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LnhkQTT0K7Xn for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 15:06:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9FAD6605D8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.11
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.11;
 helo=mgamail.intel.com; envelope-from=aleksander.lobakin@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=UyqvQF7P
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9FAD6605D8
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:06:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797347214; x=1828883214;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=nofz481UpHuBTXmPm3Gjnhw3Xl8Zs+Vl64g6+DzC2vc=;
 b=UyqvQF7Pv9JUciKTaJj44ZWz58zCi+J7FfiUqoD7HipgBeFQCIWfSypi
 lu3lwBZK/lk4pP2Z79rj++5jbnu807cVQELNU9rO9CgGgSH6iqPbO135W
 msGTWMaHJNWu5eI5zDH4sqVMbOGsdaxRu0lVopZkdKEN22FUXD9u5D42Y
 4rCrzWGvtXa9qnZLai11NOblopDdMCU821J5BUkm92uqojJm+SAxgIZyj
 SQDwwQhFIQOvFlfCVdqtWGmZ+7wZEJHLyAQrtVqr2mUElWPlr+Ii5zqpB
 eVJjZJ6RvZpzX3jy3ZrhqtvILhF1adfAS7B/6LE63Vhs7pUWiRGqR4Ycn Q==;
X-CSE-ConnectionGUID: pfRLLM5yTh2CGyd1VEZJfA==
X-CSE-MsgGUID: tAZCeyN/TC+9iUoEu3R4Ng==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6328609"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6328609"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:06:26 -0800
X-CSE-ConnectionGUID: u9WlFTh7SnGfQhRgqR2jZg==
X-CSE-MsgGUID: RApBDMPAS7Sse8eHc5OQsg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17698885"
Received: from newjersey.igk.intel.com ([10.102.20.203])
 by fmviesa010.fm.intel.com with ESMTP; 15 Dec 2026 07:06:25 -0800
From: Alexander Lobakin <aleksander.lobakin@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, stable@vger.kernel.org
Subject: [PATCH iwl-next v5 3/4] idpf: robustify optimal NUMA node ID picking
 when configuring XDPSQs
Date: Tue, 15 Dec 2026 16:05:22 +0100
Message-ID: <20261215150523.1754126-4-aleksander.lobakin@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215150523.1754126-1-aleksander.lobakin@intel.com>
References: <20261215150523.1754126-1-aleksander.lobakin@intel.com>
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The current code wants to allocate per-queue structures according
to 1:1 mapping of XDPSQs and CPUs, picking the closest node with
memory. There are two issues with passing the queue ID directly
to cpu_to_mem(), however:

1. The number of XDPSQs can be bigger than nr_cpu_ids if the number
   of RQs is bigger than the latter -- to map RQs to XDPSQs 1:1 for
   XSk. This is a straight out-of-bounds.
2. cpu_to_mem() is reliable only for online CPUs, not for anything
   below nr_cpu_ids.

Fix both right away by wrapping the queue index around nr_cpu_ids
and check if resulting CPU is online before calling cpu_to_mem().
If it's not, but the queues are shared (less queues than CPUs),
try other CPUs that will be using this queue. Pick the closest
online CPU if none found -- we don't have a better option.

Fixes: ac8a861f632e ("idpf: prepare structures to support XDP")
Cc: stable@vger.kernel.org # 6.18+
Signed-off-by: Alexander Lobakin <aleksander.lobakin@intel.com>
---
 drivers/net/ethernet/intel/idpf/xdp.c | 29 +++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/xdp.c b/drivers/net/ethernet/intel/idpf/xdp.c
index 48320ea004df..93d337cd2e24 100644
--- a/drivers/net/ethernet/intel/idpf/xdp.c
+++ b/drivers/net/ethernet/intel/idpf/xdp.c
@@ -149,22 +149,43 @@ void idpf_xdp_copy_prog_to_rqs(const struct idpf_q_vec_rsrc *rsrc,
 
 static void idpf_xdp_tx_timer(struct work_struct *work);
 
+static int idpf_xdpsq_nid(u32 cpu, u32 num)
+{
+	int nid = NUMA_NO_NODE;
+
+	cpus_read_lock();
+
+	for (u32 i = cpu % nr_cpu_ids; i < nr_cpu_ids; i += num) {
+		if (cpu_online(i)) {
+			nid = cpu_to_mem(i);
+			break;
+		}
+	}
+
+	cpus_read_unlock();
+
+	if (nid != NUMA_NO_NODE)
+		return nid;
+
+	return cpu_to_mem(cpumask_local_spread(cpu, NUMA_NO_NODE));
+}
+
 int idpf_xdpsqs_get(const struct idpf_vport *vport)
 {
 	struct libeth_xdpsq_timer **timers __free(kvfree) = NULL;
+	u32 sqs, num_xdp_txq = vport->num_xdp_txq;
 	struct net_device *dev;
-	u32 sqs;
 
 	if (!idpf_xdp_enabled(vport))
 		return 0;
 
-	timers = kvzalloc_objs(*timers, vport->num_xdp_txq);
+	timers = kvzalloc_objs(*timers, num_xdp_txq);
 	if (!timers)
 		return -ENOMEM;
 
-	for (u32 i = 0; i < vport->num_xdp_txq; i++) {
+	for (u32 i = 0; i < num_xdp_txq; i++) {
 		timers[i] = kzalloc_node(sizeof(*timers[i]), GFP_KERNEL,
-					 cpu_to_mem(i));
+					 idpf_xdpsq_nid(i, num_xdp_txq));
 		if (!timers[i]) {
 			for (int j = i - 1; j >= 0; j--)
 				kfree(timers[j]);
-- 
2.56.1

