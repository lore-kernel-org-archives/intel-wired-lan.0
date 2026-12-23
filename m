Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82421606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 12:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=EjBKtpfW;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ma/jf4m1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6438B60B04;
	Wed, 23 Dec 2026 12:55:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uBQQcnqYOA16; Wed, 23 Dec 2026 12:55:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B7B6D60B15
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798030532;
	b=r06Hx5EUbDAKicP244YPNl+zdk4T9gm0eUM5JRCLkIcelPyEu4T0KMFgDi3T2Ko6Pm7H
	 wuXrq5iEthM6TUuJOpiN4SnoxbYtrvFzm9qwK2R5u6kqfKlRyUeyX8kUceqF3cNRzdcIj
	 /LvRONHhTMarkVZUc5nYbcbMVMwVqeLOQIyOySiuDbxQHp+8C/YT1U4H3gGFKoAJTauig
	 vIFGzajk4AEL1/pCdwcMN8qM6dSPaBYQMu/rQPYHw0PlSKWVd4GtkhOTNz4NSjYgE+V95
	 1QDHU2wq/f3t0P0i83wXMEMD9Q16MA1tqKoZs8+yTJgtNZ7xDDyCkdv8O/Q+CaJg9Yg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798030532;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=D8Y2JA9q3kdtz4eoR7YlcSFNIuJU5bef42SleJsQtf8=;
	b=GtPlhvXolS4klNCRMrBnThRLNYUd1+AkecRorsDmJf1m/jKjXK+iB6QbKtvMM++bV5pT
	 hUxA319/XztxvToxgxC04TJHIcK9MjNk16ni9xi8zs9cqjhzFshpOGR+nkuTLbp3sMrCL
	 6ypc9cx4+VOGobQl2s4Eqfas1FR4e3jwJV6aqVG+6cUQvEDxXdrnNinteuKth/IuUWvet
	 ObHRliUxeCL4C8KrnYu4+UqWc07f1cn8AUtQ0GeGtWoWl3s1q1tmDgvilfTSNvP7POueA
	 NsvGv3RQZzb7KOhby3LrxIJPs312LN6sHRlADH5xiHXSTsDY4ibO8w9BVrC/RW34EsQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798030532;
	bh=D8Y2JA9q3kdtz4eoR7YlcSFNIuJU5bef42SleJsQtf8=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EjBKtpfWiGk6SmC1qcPTJFXQtrH74EDw+NRoXkzueZU7gwJ9eogX7Eu7h0aNHff33
	 sr6mnm3cLpYZHGoBALZj/iMogwXe6DBFgIrYms0d17SrxEXpGY/x2zLtA1Wannvm4K
	 Crk+J4p0dubejs5WuadXcflHq81KCjMl8EuHe4b/Kcg+1ltnupYSpRNwu0z8gTljI9
	 8oG3GhLMZjqjlHYDVwhDZl5RQ2DfZdiGPwNUoqy7sxHgMCil/z5jsvacNHoysV4DoQ
	 VjsaCY02jLkOpPQdWH0jEtwy1Uvynpc+naTXGbrLhrX6ReZUlMhTfwUlG/dYXc5bB8
	 RiSHiJcMi9nZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B7B6D60B15;
	Wed, 23 Dec 2026 12:55:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id CA12F352
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 12:55:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C7B3580F33
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 12:55:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gZfKcmcbNPsA for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 12:55:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 239C380EC7
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.13
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.13;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=Ma/jf4m1
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 239C380EC7
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 12:55:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798030530; x=1829566530;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=D8Y2JA9q3kdtz4eoR7YlcSFNIuJU5bef42SleJsQtf8=;
 b=Ma/jf4m1E8wSIfo/HbrQYHJJOvZOE/ht1QzIrf8Jb1j+kHWeDO1pJWSr
 ZvJq20/NEKCcUjbSWUGHnuG0eYx1mhZxyIfCtg9bavZCO8WBIFHguB3AG
 FwTAakA6RdiYQeZTSeT2oOK0A2ORMV+VjvgbbwO6K030JgNWkv34A9tXl
 Y0USr/JIVWjjqPRkaGZJK4PhT3Y5A4xVymvMynOHBrZRk6h2x6IjkrgFR
 vjTI4xoWsOCQzQBTFaBH72sdCvgVC5ifyzarhCH8pZRX44MCuKvQQaZzp
 qxv+aaBKVAalEUtJlBM19mg15CaAIOlxsEcOw0KZ3fRjtjwmAKnM224OA g==;
X-CSE-ConnectionGUID: RrqVOSiDRsy8aVRc1cnHuA==
X-CSE-MsgGUID: UhpwglEHRP2qNgwjk9OoWw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7143016"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7143016"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 04:55:30 -0800
X-CSE-ConnectionGUID: APdmqVD0Qa6eUGJucL/0sQ==
X-CSE-MsgGUID: XdWxf80ISBuR4u8uTOY6Mw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="21012393"
Received: from amlin-019-225.igk.intel.com ([10.102.19.225])
 by fmviesa011.fm.intel.com with ESMTP; 23 Dec 2026 04:55:29 -0800
From: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 aleksandr.loktionov@intel.com
Subject: [PATCH iwl-net v4 3/3] ice: validate VF FDIR queue region action
Date: Wed, 23 Dec 2026 13:55:25 +0100
Message-ID: <20261223125525.331565-4-aleksandr.loktionov@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261223125525.331565-1-aleksandr.loktionov@intel.com>
References: <20261223125525.331565-1-aleksandr.loktionov@intel.com>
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The VIRTCHNL_ACTION_Q_REGION filter covers 2^region queues starting at
the index the VF supplies.  The index and the region go into the
programming descriptor (QINDEX and TO_Q), which the hardware
interprets relative to the VF's VSI, so a region extending past the
VSI's Rx queues lets the VF steer matched packets to queues belonging
to another VF or to the PF.

Reject a region that does not fit the 3-bit TO_Q field (it would be
silently truncated) and require the whole range to fit within the
VSI's Rx queues.  No alignment of the index is required for this to
hold: however the hardware combines the index with the hash bits, no
queue it selects from the region is at or above index + 2^region.
The rejected action fails the whole add request.

Fixes: 346bf2504397 ("ice: Add new actions support for VF FDIR")
Signed-off-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
---
 drivers/net/ethernet/intel/ice/virt/fdir.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/virt/fdir.c b/drivers/net/ethernet/intel/ice/virt/fdir.c
index f3af7de..244da64 100644
--- a/drivers/net/ethernet/intel/ice/virt/fdir.c
+++ b/drivers/net/ethernet/intel/ice/virt/fdir.c
@@ -1192,6 +1192,17 @@ ice_vc_fdir_parse_action(struct ice_vf *vf, struct virtchnl_fdir_add *fltr,
 			break;
 		case VIRTCHNL_ACTION_Q_REGION:
 			dest_num++;
+			if (action->act_conf.queue.region >
+			    FIELD_MAX(ICE_FXD_FLTR_QW0_TO_Q_M) ||
+			    action->act_conf.queue.index +
+			    BIT(action->act_conf.queue.region) > vsi->num_rxq) {
+				dev_dbg(dev,
+					"Invalid queue region %u/%u for VF %d\n",
+					action->act_conf.queue.index,
+					action->act_conf.queue.region,
+					vf->vf_id);
+				return -EINVAL;
+			}
 			input->dest_ctl = ICE_FLTR_PRGM_DESC_DEST_DIRECT_PKT_QGROUP;
 			input->q_index = action->act_conf.queue.index;
 			input->q_region = action->act_conf.queue.region;
-- 
2.56.0

