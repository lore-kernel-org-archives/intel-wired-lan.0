Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A6E606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 01:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ka2VQoAw;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dRTCsF8i
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A93C540E93;
	Thu, 17 Dec 2026 01:13:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9ICFBrOaThcy; Thu, 17 Dec 2026 01:13:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0913340E53
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797470018;
	b=O/lglIEvgAhxpUdWC+nLRbz63mnBQ58UyYjr7gdhwvfzroLzps2b/DoiVYzDFDzxFD1R
	 2l6dgBqIrzistBRB2lWzfVqp6LsPNM49XDrBcRkXS9eXEPBrsJEVMk4bwJl56stfShgwR
	 5jTIfmZpVX8fzA8zq/6YNioLaDjagQMMnxM58T+LXFooksKFW2nujL2RQuLmVC4dvOPZ4
	 YkUyehPmUNJNlpB5Pd7Z8Rn5qxvfRO6rtPdZNo3FDhNK0thZ2w9s2TWgu3vWG2vfieEfE
	 Ed5igo266+ropKA4AKXjGM4ueIPhXkycuVHpu257zy+wM3gYz2VvTJBVGP0Dc+r6m6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797470018;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=aMMvdmseJwoctk1EfPpFwezYbnmFpeMu2QB7my63N10=;
	b=iyZw3ddg7tmUVF/vr6kQZ9VG7ewuErlyb0OfkspEukJFfWlAX36+LpJ2zeaMIQaoQn3d
	 RTzSfIytuAKCBgZZB8AIZLYZFhADbI8K/qLl9pqY9mYZCmJgdplnRZH7+foG/hNAquR+a
	 OeVImhLWnn6ikGjLeX9l+ItvlJFfw9HoezJoeej9Vs6YL3ohFZr4aCpCOwe3YdxhEKqOL
	 DC8cjuHnWXx1xk60SaMr2fOsC3BuGJ7BBvSsohYF0+Kt0dZ+rs5dGBzjUW7VaMlzPnUY7
	 BDM371EH8Xi4J7MBeKJkf1ne0j67MHs/CS4TPTJvsXnLuNhkDXBde53KT/Qv7QQbq1w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dRTCsF8i;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797470018;
	bh=aMMvdmseJwoctk1EfPpFwezYbnmFpeMu2QB7my63N10=;
	h=From:Date:Subject:References:In-Reply-To:To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ka2VQoAw7MZpWzou/pm+ZObA/ArQMGJrsAMkzo4xyIq5aVRlERWbi8IIGdjlQku3H
	 4K1ryy38YKwTKtGRC4Z8jNvjABTgM5L1NbcKIpOAXR78ZFUYqkUz4RzY5bX536Edkw
	 DJu6xOkOnljiviaUz2RTT6R6RggNX5Cmd61VLxHb/irVZhJG4Ypp3SaQdvxwaYct/W
	 /nPGKXMGh2PWzzP9vfBKDGeEFcTo+2oVjvFAwGcRj37JggV+6RoPgEm3WtnmcR3mXP
	 vpi6CmuFmtzjNuOoNbtNT5Q1fPs0cco8UDArOHOv/ytaRWq1wASB5tYsCi/VgK7Oc1
	 CDoUYQ9aXzhOA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0913340E53;
	Thu, 17 Dec 2026 01:13:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 40FC92FB
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:13:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 26ED340E13
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:13:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yasN-qSR6EkL for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 01:13:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6491740E53
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=198.175.65.13
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.13;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=dRTCsF8i
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6491740E53
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:13:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797470012; x=1829006012;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to;
 bh=aMMvdmseJwoctk1EfPpFwezYbnmFpeMu2QB7my63N10=;
 b=dRTCsF8i2nkeIfIlqz1xSOkI4m7p0I4OReM3+zRq/kBiuUV4e0CHPUN7
 3pac9JI3xuQn/OBXa7i9y8TaExI4A8rFK+cQUgyJ+VEXOzN8KF/SeB6iq
 ymPb4bX+zfTC4bchurnsGJSnSOUh3boRqrbKLrrZIpBT+8W1UT8pLrwVe
 zqTOkfqpW+Msf32u8PeSJw7SwkWRRhNNY5XxZdjvJBQGVkctXi3LCPSFF
 kG9FsNl8IM0T+lrffL6u7Bwt1KB7mdltlcmiEZHLlMgYB9Cn4w/ylOsUU
 /ZOQyG0VmNjB8Ij0Y4FJ3+ZUdSGLFi2UiYJ668Pol8JeJS7JgXtv9ccjf w==;
X-CSE-ConnectionGUID: RGUolRa8SJOloKT+4Vps2g==
X-CSE-MsgGUID: Nhb5RrynQnaRDtai0qNT4w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6497403"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6497403"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 17:13:29 -0800
X-CSE-ConnectionGUID: PSFnSJArSUyazSx/oXd5Rw==
X-CSE-MsgGUID: OWLX2NKOQtWY5toh/p6FbA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17572112"
Received: from orcnseosdtjek.amr.corp.intel.com ([10.166.28.128])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 17:13:30 -0800
From: Jacob Keller <jacob.e.keller@intel.com>
Date: Wed, 16 Dec 2026 17:13:00 -0800
Subject: [PATCH iwl-next v6 4/6] ice: mark all port Tx trackers stale not
 just owner
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-jk-e825-e830-timecounter-v6-4-0ec1a718cb8a@intel.com>
References: <20261216-jk-e825-e830-timecounter-v6-0-0ec1a718cb8a@intel.com>
In-Reply-To: <20261216-jk-e825-e830-timecounter-v6-0-0ec1a718cb8a@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>, 
 Anthony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Przemyslaw Korba <przemyslaw.korba@intel.com>, 
 Grzegorz Nitka <grzegorz.nitka@intel.com>, 
 Sergey Temerkhanov <sergey.temerkhanov@intel.com>, 
 Maciej Machnikowski <maciej.machnikowski@intel.com>, 
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>, 
 Jacob Keller <jacob.e.keller@intel.com>
X-Mailer: b4 0.17-dev-67df5
X-Developer-Signature: v=1; a=openpgp-sha256; l=2461;
 i=jacob.e.keller@intel.com; h=from:subject:message-id;
 bh=LaQZ1+O9AWgldA5+hfCqp7qzjyY2MxXxTP1/8vjzBK0=;
 b=owGbwMvMwCWWNS3WLp9f4wXjabUkhmxlc8Pr2qKe0yY++75rtrbZvBN3X0ivlVvq7+Joofvjt
 sSs51f2dpSyMIhxMciKKbIoOISsvG48IUzrjbMczBxWJpAhDFycAjCR65cZ/vvwd53UdRBIn5pw
 aMvBWva4j7Pt3onqH+FIW1sukDGzUI3hf+5ik9y/tw3C96gKvjr8RXLRxmvyMze9Np1o+/Lw6yj
 1v6wA
X-Developer-Key: i=jacob.e.keller@intel.com; a=openpgp;
 fpr=204054A9D73390562AEC431E6A965D3E6F0F28E8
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ice_ptp_reset_cached_phctime() function is called when the driver
performs a direct clock adjustment either via ice_ptp_settime64() or
ice_ptp_adjtime(). To ensure that timestamps do not get extended with an
incorrect cached offset, all outstanding timestamps are marked stale to
prevent reporting them to the stack.

This was only done for the timestamp tracker associated with the clock
owner, and not for the other ports. Introduce and use the
ice_ptp_mark_all_tx_tracker_stale() function to mark all timestamps as
stale, not just those operating on the clock owning PF.

Signed-off-by: Jacob Keller <jacob.e.keller@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_ptp.c | 27 ++++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
index e14a80552dac..597aade0dbaa 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -848,6 +848,31 @@ ice_ptp_flush_all_tx_tracker(struct ice_pf *pf)
 	srcu_read_unlock(&ports->srcu, srcu_idx);
 }
 
+/**
+ * ice_ptp_mark_all_tx_tracker_stale - Mark all unfinished timestamps stale
+ * @pf: Board private structure
+ *
+ * Mark currently outstanding Tx timestamps for all ports as stale. Called by
+ * the clock owner when a time adjustment is made to prevent accidentally
+ * extending timestamps captured before the adjustment.
+ */
+static void ice_ptp_mark_all_tx_tracker_stale(struct ice_pf *pf)
+{
+	struct ice_port_list *ports = &pf->adapter->ports;
+	struct ice_ptp_port *port;
+	int srcu_idx;
+
+	srcu_idx = srcu_read_lock(&ports->srcu);
+	list_for_each_entry_srcu(port, &ports->list, list_node,
+				 srcu_read_lock_held(&ports->srcu)) {
+		if (!kref_get_unless_zero(&port->ref))
+			continue;
+		ice_ptp_mark_tx_tracker_stale(&port->tx);
+		kref_put(&port->ref, ice_ptp_release_port_srcu);
+	}
+	srcu_read_unlock(&ports->srcu, srcu_idx);
+}
+
 /**
  * ice_ptp_release_tx_tracker - Release allocated memory for Tx tracker
  * @pf: Board private structure
@@ -1036,7 +1061,7 @@ static void ice_ptp_reset_cached_phctime(struct ice_pf *pf)
 	 * to us extending them with the wrong cached value resulting in
 	 * incorrect timestamp values.
 	 */
-	ice_ptp_mark_tx_tracker_stale(&pf->ptp.port.tx);
+	ice_ptp_mark_all_tx_tracker_stale(pf);
 }
 
 /**

-- 
2.56.1.663.g77904e546de3

