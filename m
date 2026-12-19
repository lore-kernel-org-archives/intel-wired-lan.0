Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953DA606A32D
	for <intel-wired-lan@archiver.kernel.org>; Sat, 19 Dec 2026 00:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=OvbMqXqG;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ot8hK5zQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 73FF36101B;
	Sat, 19 Dec 2026 00:24:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BSL48tdKt374; Sat, 19 Dec 2026 00:24:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DDCAA6103A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797639854;
	b=kswnP9uWA8tZJm45Ni2V42iOWJRLMHrybgZRzo4ZXmRif34kYZavs6jcH7Pptup9HwsT
	 DajNDnS0vqN8UjMl+vWu7nr8I3hQTnKyRyTk8PFUfYSHPBKQKvHt7H9WiR/sQyXP7Qeuf
	 wGdckFVpy56VFApVrRH+GToCNhVSXP2C8UrhICLjnHCa6u9narx/VRTuFbgnywcxBLj5D
	 zKMRviIY8X657/9a3GbUTNANjbju+TOjiJPAgWfc1XH5As4NvMFmnUqHhkFZqEHKJT7PD
	 4l2+sR01y9BC82KXwozgECoGh5eWv7CHtHHRBVfoh7nh31kXWXzSPN7dBmcX3C3b+Gw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797639854;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Rs9RJ7vhYQaEeumqzsO453owrmi8HURa0zneDe5/YcQ=;
	b=VCJo+r5IhN2GTG401IyXlw0SLXM3He6WVqXYV0BiNatPwvtdi7644RGy1L6WAIZhqOQe
	 94Vj0gnOTJ6csLrunoD0+bwowjpEkcSKe4TZGf7dk39KH9o7PgVPmjgefDV1CEEyATahC
	 UZoXed1d+/4NC3rOtbpMYu75tEIJfj5prHrYTNUM9QgNv8ZI0XtAIXXWqwHfQvW+F8rmg
	 oDEdXqsfd0UKGYgce0S378mRICIyAuAegR8/veczN8DckAYJ5c0y7IdmnxYWEnawF9EC6
	 y//iffbjukyMO/b7nqAGt7mWUgQA5k1PUiWs/yQzKHFY93ZWObpO1WHnKqOx3a2jXtQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797639853;
	bh=Rs9RJ7vhYQaEeumqzsO453owrmi8HURa0zneDe5/YcQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OvbMqXqGT9WF422S2YMqiTOs0TEBpCz/+cxadpUUMpco9ecS82AKEbIdlxsWZ4Wo5
	 K1x1Y3c9fA0uUxfRwXahXS6D5jR1fHXoG+gybuJ8aR004VRwkRQrP1ivJ48gB+iuNG
	 tMVS2SD+nNyGJQnaNim7T8iAYDXQ05OneF1pWe2d/lPqhmOzYz8GLLB/gb0ClhCHeP
	 ur8kXzk49kKViewwOSc4gndgEx52ayK0e3jIyq5cua3etbGaM1FQVVE549AEgHo5XB
	 nHY9QscbV9lfQ0LsMcgIaCzBzbHUk3bbE+Q49ngv2mVzvzGlrwSwVT0I2j0HWMebSA
	 1avbjVDMMCFnw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DDCAA6103A;
	Sat, 19 Dec 2026 00:24:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6B75B30A
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 00:24:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5144E402B0
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 00:24:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7I0AiWpdVGAj for <intel-wired-lan@lists.osuosl.org>;
 Sat, 19 Dec 2026 00:24:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3FA5D40070
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=198.175.65.20
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.20;
 helo=mgamail.intel.com; envelope-from=konstantin.ilichev@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=Ot8hK5zQ
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3FA5D40070
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 00:24:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797639851; x=1829175851;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Rs9RJ7vhYQaEeumqzsO453owrmi8HURa0zneDe5/YcQ=;
 b=Ot8hK5zQZQnSyYItVJ6mDxrb4mrJzrvxOctXAPrLaev7FSH7bsuz2wr0
 dHn98E9Xf5620179PD+Fzm0fVZPl3d08O7JcJLxyxDgSa0VEbDXLehAQE
 H/yXCdmfjORsZSRA9DX30FDROEc4+eIaaX2gjn1/ipMCcY4nt5cqqxIR4
 OZQL51xKAihEE1EmmYEXMXuNxLEZRPGtjJ8KV4bUoPZeEMDTOnLCkdmXW
 ROAQixD9/ilPmHbn5l40y+cXPXbhbNQ8F6fqIQpvKBJvnZy+4OHjWTD+F
 KoLCWXKxuuaTzezlpL277rsRNRuEEui7wreFLHcCkBa2H6pB3FRY8wRlq A==;
X-CSE-ConnectionGUID: 8i/K7BW9RrS2St11+I1Z7g==
X-CSE-MsgGUID: ScqLdBxAScOeuAhy/JCNjg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6854830"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6854830"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 16:24:11 -0800
X-CSE-ConnectionGUID: zIryQWL9Rr2vRUjXd3i2fQ==
X-CSE-MsgGUID: eAnf3bCzR0GKU8fEktAJGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="18665781"
Received: from gklab-003-005.igk.intel.com ([10.91.173.16])
 by fmviesa006.fm.intel.com with ESMTP; 18 Dec 2026 16:24:09 -0800
From: Konstantin Ilichev <konstantin.ilichev@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 aleksander.lobakin@intel.com, przemyslaw.korba@intel.com,
 aleksandr.loktionov@intel.com, samuel.salin@intel.com,
 Konstantin Ilichev <konstantin.ilichev@intel.com>
Subject: [PATCH iwl-net 2/5] idpf: fix stale Tx queue array pointer after soft
 reset
Date: Sat, 19 Dec 2026 01:23:56 +0100
Message-ID: <20261219002359.3255522-3-konstantin.ilichev@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219002359.3255522-1-konstantin.ilichev@intel.com>
References: <20261219002359.3255522-1-konstantin.ilichev@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When resetting an up vport, idpf_initiate_soft_reset() copies the
vport before idpf_vport_stop() frees its Tx queue pointer array.
The copy retains the freed pointer, which is then copied back to
the original vport.

If queue group allocation fails during reopen, before a new Tx queue
array is allocated, cleanup operates on the stale pointer. This can
result in a double free or, with XDP enabled, a use-after-free in
idpf_xdpsqs_put().

Clear the pointer in the copy after stopping the vport. Also skip
XDP queue cleanup when the array is NULL. This prevents a NULL
dereference if allocation fails before the array is available,
including when allocation of the array itself fails.

The issue was identified by GitHub Copilot through AI-assisted
static code analysis. It has not been observed on hardware, and
the fix has not been tested on real hardware.

Fixes: f01032a2ca09 ("idpf: fix memory leaks and crashes while performing a soft reset")
Fixes: ac8a861f632e ("idpf: prepare structures to support XDP")
Signed-off-by: Konstantin Ilichev <konstantin.ilichev@intel.com>
---
 drivers/net/ethernet/intel/idpf/idpf_lib.c | 5 +++--
 drivers/net/ethernet/intel/idpf/xdp.c      | 2 +-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/ethernet/intel/idpf/idpf_lib.c
index f0ebc0f18620..c0fbf5789fff 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
@@ -2104,10 +2104,11 @@ int idpf_initiate_soft_reset(struct idpf_vport *vport,
 		set_bit(IDPF_VPORT_DEL_QUEUES, vport->flags);
 		idpf_vport_stop(vport, false);
 
-		/* Drop the stale pointer in the clone, as rxq_grps was freed
-		 * by idpf_vport_stop().
+		/* Drop the stale rxq_grps and txqs pointers from the clone,
+		 * as they were freed by idpf_vport_stop().
 		 */
 		new_rsrc->rxq_grps = NULL;
+		new_vport->txqs = NULL;
 	}
 
 	err = idpf_send_add_queues_msg(adapter, vport_config, new_rsrc,
diff --git a/drivers/net/ethernet/intel/idpf/xdp.c b/drivers/net/ethernet/intel/idpf/xdp.c
index cbccd4546768..bd342de35c2e 100644
--- a/drivers/net/ethernet/intel/idpf/xdp.c
+++ b/drivers/net/ethernet/intel/idpf/xdp.c
@@ -207,7 +207,7 @@ void idpf_xdpsqs_put(const struct idpf_vport *vport)
 	struct net_device *dev;
 	u32 sqs;
 
-	if (!idpf_xdp_enabled(vport))
+	if (!idpf_xdp_enabled(vport) || !vport->txqs)
 		return;
 
 	dev = vport->netdev;
-- 
2.47.3

