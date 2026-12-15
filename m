Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F19A606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 00:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=BR8fXgM6;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EhnDjJx6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 35BBD60907;
	Tue, 15 Dec 2026 00:21:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z2-72WUPzJKF; Tue, 15 Dec 2026 00:21:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9F0D5608E0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797294104;
	b=nhzVZoZqG4e/5jbT615vq9sDJ+mtTCzAaFsBw0A2E7B2QurKQo50Kqsu1sdlZYqF7Dt4
	 cvjWQ/6TZRJ1+ff5xfBTQ7isdAILXaWN9jyPqHpr7WOVw5DSDEVlMBO/J6XXc6bIWvqYC
	 HpNiaNC8EjBZzzoZ5nAmRVOldOJise4Yw/ebezyQQe9WKn1TwuGbrZsQMSQtRHjbg3wOC
	 6JdYZxsXJdXuc7uHqdtuBmquZy8HlxbncWVKryCjbMWZHvQSyPYpSAU8ShDzqGl2drCNe
	 5tV4GIpVk9mz1pGNimj3W2tyqf/ha/O4WCWRtQuiaCFxcE6IwGQVlf3eyqZ786B99uw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797294104;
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
	bh=ErJDZQwCmmhFxdSzdXHJ1OqyKlhvv7XFG6RWhxcOdLk=;
	b=huj+t5Y5cnYnD/EQjWYwAMzjB100k1m38sHF9webPJ4QceVJ886kvPYMABX5NUMteiQh
	 OZQqx6ybEMQOE2sAcZkOuTlfJhvbXksgU4JhYMlXjQvOnTlZyK4mjuEcsmIlnamxmb77A
	 io8RLNBtSwxszEAQBNJo0XlNCZXydOpSXOEQJ1LHiUwqs3/TJPVZpu2NQX7oJnDMqlVQP
	 t0PwDgHecj+gRXArjlWpHEiJSwg1RU78tfJB7/tJ+q87mE4ESEJAQYpsVOZsrF5+Kdd9T
	 UjxraXPSaIs4i6DvKIlX4HA2YpjWnzF2QHFgCaa8tLL51aDAcSfTMcsiDw24iBIjm/w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EhnDjJx6;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797294104;
	bh=ErJDZQwCmmhFxdSzdXHJ1OqyKlhvv7XFG6RWhxcOdLk=;
	h=From:Date:Subject:References:In-Reply-To:To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BR8fXgM6N7UeICopYt5KtSf/wIhIFafLnFDF430lyYw3UQW2W7HYgbvOvBqZ0YZ1/
	 znV9TbhDF3zkz7l7a6TvuC9BrFJiDnu/8Vwhss5+7lodsrx69kjk7aL8OcQzyKvwTJ
	 O5sX94xGS6NWdBGd0PT2RbKS+VdhGwxncN/OfUyn5EaNEjcg2UF3pkULUSRL6fJpHF
	 zU+hnaojGRf+JghGo2zGrQJoaNlTsd5DcHtXANw0eRt7JHM2dYUCqudDkHzgjSB4F/
	 xn85d+h9oHavoSvREDoRkL51fzFTEW3p1CGpKesxgbEWvzfU8gIgNZ2ERYUromHMc2
	 2ptbJTA9SiZcQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9F0D5608E0;
	Tue, 15 Dec 2026 00:21:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B0B4925C
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 00:21:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9763860A59
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 00:21:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ti5htAa4mi9u for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 00:21:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D76CC608F2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=192.198.163.7
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.7;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=EhnDjJx6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D76CC608F2
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 00:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797294102; x=1828830102;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to;
 bh=ErJDZQwCmmhFxdSzdXHJ1OqyKlhvv7XFG6RWhxcOdLk=;
 b=EhnDjJx6Cgxr+zNcOVU0k0zhQe5LqgAfbdq4nT1wG/b9rfDPlEPkkmHE
 AAOWyOgf0mMEEn+mUB5oRI2B5p345FTtWJiazTEPQTUOZpd6SUEDfBKTq
 mITLssOof5bfMwoEH1NKtNJ3QpkYwX4mRV3oBXNEV3y+KpT2B4KCrxOiW
 b00I4x1ENO9evSgmoVpppku2MloRk8GA9i7+tMQsKWrWDY+whZorUX9cq
 2Xet3U03NcLvf2dXx5VMqogHSBLVRRhSbuhu5++CXlAnWsL/EHF6siXq/
 n5AlFvAsum/U/4krV5gebXcL6p+80al0nJDz07Io1hNHBHzlxcpj5tFgl A==;
X-CSE-ConnectionGUID: FM53PPBqRHy9wOnKnmkM8g==
X-CSE-MsgGUID: ll0kYuJbRpKvSA5lo7nGrw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6190677"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6190677"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 16:21:41 -0800
X-CSE-ConnectionGUID: tgcauHgnRAq7bWftmE4z8w==
X-CSE-MsgGUID: Och28Pl6SDKxF0Z1S3Jkzw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16898049"
Received: from orcnseosdtjek.amr.corp.intel.com ([10.166.28.128])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 16:21:40 -0800
From: Jacob Keller <jacob.e.keller@intel.com>
Date: Mon, 14 Dec 2026 16:20:50 -0800
Subject: [PATCH iwl-next v5 3/5] ice: mark all port Tx trackers stale not
 just owner
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-jk-e825-e830-timecounter-v5-3-04afed17f504@intel.com>
References: <20261214-jk-e825-e830-timecounter-v5-0-04afed17f504@intel.com>
In-Reply-To: <20261214-jk-e825-e830-timecounter-v5-0-04afed17f504@intel.com>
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
 bh=rjBWhV28Qqk2GhXJJt9w+2Qs/Sv50Ok3lQjiE8qIOpo=;
 b=owGbwMvMwCWWNS3WLp9f4wXjabUkhmyF9j9bLMoOi/Iz1kdZTuR6f+z4m4+XHheJr+xa+rQy6
 mnqAsXdHaUsDGJcDLJiiiwKDiErrxtPCNN64ywHM4eVCWQIAxenAExEaCsjw/xLCgXPbk8o3X6Q
 b0ex2JwDDE3sAWWvXvuqT1QVnmz5somRYdeUPEXtj/pyXeen+8edMm1RsBYLmcQ4o5B3WZiIRN0
 vVgA=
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 58872e25c234..f7f953f89734 100644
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

