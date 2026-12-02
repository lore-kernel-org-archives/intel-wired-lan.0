Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D3E606A325
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 12:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=7/7BlTxI;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L2pOXlog
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 14BEE80E63;
	Wed,  2 Dec 2026 12:50:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6mMHLNiuppFf; Wed,  2 Dec 2026 12:50:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3B01780E6D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796215814;
	b=OVZRG1f+KcfdmDXPs6634GYB9eE8wr0Db8rOglcwcbIEHlvJv+CbmP/amEvS2sF/40g2
	 4F+kN+y9m6XuVED0MLwctahz0WmnOOYjxJPpWZvGZPF9VqE77UGsRkATpZX1QFGRhIGyq
	 bj7F8GLb4Roqv/8chBYZByYpwLcLgZGHqktNw2ixo/cjLVilJLOVtXHMtCg8AnzcxNK3J
	 tx+3fVRRvo7Mfl39zdlnq712iumsFEOGO8mGq51gMgYuMu2e55NTgapYUwuvEzqp/oB7N
	 FM4YBA6itaI8PrT4AULqMh5HA2iCcpWKZgsWnLmUK35JJZ4bgPMyQhnL7RINmtdy2kg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796215814;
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
	bh=H1p73ZmtXrv4APNFFPo0gBLMPrQDDeqWbAYq8kZgF6E=;
	b=Y3FqsQPxfmTmLuPaq7Z2DpK+xvrk77X7Sau1DWpCGcnVZ/v5hzfoCiXZQV609z+B3bYS
	 wPHz08DQJ/2tcaBV+iq2qtsgugAqOcT5xJm4sJgnJdCJXx2nnw1fInNIyqOUjQtFcfLhm
	 Wv/urkw/PUrpTg2S7fNXHyifwRLBTh38T+D24UCOFxg6t1OPzzsckcC0bpnykxobR4AU+
	 3JA4QX0bHr3sL4m3+LGk2gDoH8qx2swTNYiR8Sz64mOsV6jopXRAAm/mIJ2gQPsq+el0Q
	 GB0mayMFShQapZEor0lJdYGgfDLZsIsOw7Mxsgq+bUVzqre1ClnCdPxCeHSmwMsFgqw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796215814;
	bh=H1p73ZmtXrv4APNFFPo0gBLMPrQDDeqWbAYq8kZgF6E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=7/7BlTxIMUgmh2h9NLIdIv8UMIXgmPrNRcdCdY0u8GakSHE5qNp0gfLes9Xm/N69q
	 3Xm0BzgS7qJw3hxuwAMz9Yoj+L346FjclJlSgjp+C7IHtZs6vdwaiFoyC8MA3DhDUy
	 G0rBiDPFr/nh/qPrAryj28/gOcwS7T9Wlk82QdsDmW4WBdncLMGkVZuVhKcCQiwBjk
	 Y2bGTfY+M6H6rRE5DNu6aaykjL/Lq3VdXFeKjHZYFJR8MVU71devR+EVbCynWQ1961
	 JbBbfEZcLz2/vs2txuXCUZvWDdp7Vjj8q0LjtGshyMk1v7jro/OqHISH99iiD+wtQo
	 9O/W4+s/XKY5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3B01780E6D;
	Wed,  2 Dec 2026 12:50:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id F26213C0
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 12:50:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E465F60791
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 12:50:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mQeomb4Nou47 for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 12:50:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DA18B606C2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.12
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.12;
 helo=mgamail.intel.com; envelope-from=przemyslaw.kitszel@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=L2pOXlog
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DA18B606C2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 12:50:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796215811; x=1827751811;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=H1p73ZmtXrv4APNFFPo0gBLMPrQDDeqWbAYq8kZgF6E=;
 b=L2pOXloguwndv3oTtiIVuU5DoYKTJFZOPWcx35pW883V4Cvzw7JomeSu
 pWZy/cz6tk3iKp+JAAc5XNFUKYQ56RRLQUiefGZb91jYzNJnVm8Fkl4no
 ENmOCXsYevt5Mw6HmmGK61bKfI4ntbMfkPZgtzeizxGEvlBYT+++I4RoP
 pOglkF9nj18oCPpKbqVm+/sHQuRYiFAuMgdYwDA1by9BvrXteR/2eeQFY
 O2GNAN4kInq7RoDZz0okIjpiPjdPX9p+kwaCnAiCJF7KfPziXKyqPO1q7
 MTjLfmgDG0n2xirt227YyYQcASb14Y5kB+CpRBp+peYPxMD+TZpiYumE9 w==;
X-CSE-ConnectionGUID: +Vk645McQk2dbNLKkkeRsg==
X-CSE-MsgGUID: Ls8/H7nJR365Uz6oL4lIkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5052217"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5052217"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 04:50:11 -0800
X-CSE-ConnectionGUID: Hp8Bw5b+RcuO5RujoDE7sg==
X-CSE-MsgGUID: rIJgESU+RJqA8qOrrrnrJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="15168158"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
 by fmviesa012.fm.intel.com with ESMTP; 02 Dec 2026 04:50:05 -0800
Received: from pkitszel-desk.tendawifi.com (unknown [10.245.245.159])
 by irvmail002.ir.intel.com (Postfix) with ESMTP id 29A802FC51;
 Wed,  2 Dec 2026 12:50:03 +0000 (GMT)
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
To: netdev@vger.kernel.org, pabeni@redhat.com, willemb@google.com,
 donald.hunter@gmail.com, jiri@resnulli.us
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 horms@kernel.org, andrew+netdev@lunn.ch, Petr Oros <poros@redhat.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net 1/3] ice: move only the valid VF queues on LAG reclaim and
 reset rebuild
Date: Wed,  2 Dec 2026 13:48:01 +0100
Message-ID: <20261202124956.18277-2-przemyslaw.kitszel@intel.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
References: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ice_lag_reclaim_vf_tc() and ice_lag_move_vf_nodes_tc_sync() pass the
number of queue contexts to ice_aq_cfg_lan_txq(), but ice_lag_qbuf_recfg()
fills the buffer only with the queues that have a valid TEID and queue
handle, fewer when a VF uses fewer queues than it has. The command then
also gets the zeroed entries from the end of the buffer, which are not
queues of that VF. Pass the count of valid queues returned by
ice_lag_qbuf_recfg(), as ice_lag_move_vf_node_tc() already does.

Fixes: 1e0f9881ef79 ("ice: Flesh out implementation of support for SRIOV on bonded interface")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179555745171.3135.7481127088391251734@kernel.org
Signed-off-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_lag.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_lag.c b/drivers/net/ethernet/intel/ice/ice_lag.c
index 08a17ded0ad5..ceac5e7ded2a 100644
--- a/drivers/net/ethernet/intel/ice/ice_lag.c
+++ b/drivers/net/ethernet/intel/ice/ice_lag.c
@@ -1277,7 +1277,7 @@ ice_lag_reclaim_vf_tc(struct ice_lag *lag, struct ice_hw *src_hw, u16 vsi_num,
 		goto reclaim_none;
 	}
 
-	if (ice_aq_cfg_lan_txq(hw, qbuf, qbuf_size, numq,
+	if (ice_aq_cfg_lan_txq(hw, qbuf, qbuf_size, valq,
 			       src_hw->port_info->lport, hw->port_info->lport,
 			       ICE_AQC_Q_CFG_TC_CHNG, NULL)) {
 		dev_warn(dev, "Failure to configure queues for LAG failover\n");
@@ -2495,7 +2495,7 @@ ice_lag_move_vf_nodes_tc_sync(struct ice_lag *lag, struct ice_hw *dest_hw,
 		goto sync_none;
 	}
 
-	if (ice_aq_cfg_lan_txq(hw, qbuf, qbuf_size, numq, hw->port_info->lport,
+	if (ice_aq_cfg_lan_txq(hw, qbuf, qbuf_size, valq, hw->port_info->lport,
 			       dest_hw->port_info->lport,
 			       ICE_AQC_Q_CFG_TC_CHNG, NULL)) {
 		dev_warn(dev, "Failure to configure queues for LAG reset rebuild\n");
-- 
2.51.1

