Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1489606A320
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 08:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=k5J7bNpg;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=DGj90PMr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 73F26407C3;
	Tue,  1 Dec 2026 08:26:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yV58CZhL06eV; Tue,  1 Dec 2026 08:26:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7819D4063E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796113591;
	b=PZnE0yjOOtz67rtiV40uJmO6YbmDeti2tR/nNWjPoK3qqQpO9sGFuOeVVzHqa/rQJKIS
	 2IqSPjx12mmdDasXy3STIeEulfr78UYSum/C9ifOc29QpSyx7JAuBSw+9yte83FrSK/Iw
	 43b9TOp/Lvq3aQWavdIcFiKRCAkXOLeUtYZEkhdRrqdELAL0VHD7DkAhmnkeU8hHsbh0C
	 yDiPFqaL9DgnxCI3f0IRXywUHk6nsu7PMTGfo/cUA+Jk1i4VnGTZJg34rJhUr3u4dWYXd
	 F3aZFFygP67fvjI/bE/7OhFztq0PkCZQGZeiWZ/NrM2BDOq7Gj+fVqdbD0Mn9WTQiYQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796113591;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-Originating-IP:X-ClientProxiedBy:
	 DKIM-Signature:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=2s4KlUy7kTwwkWYZZeXcz7ait5nlGL8rbzBtBE+cXE8=;
	b=VbYdisYMgrkcyzQ6ckwLnPcQEPIWBzzgKRx6uihUUF9tPBbpi/F/mpKjAkik8Y8o2aRJ
	 OrrofJdRhdi1diwGIWmwJLwfUjBELkHDlMAdxjQfZfIWrgCfYHGP2SCkbpFLHNJ4kr3CR
	 pHVkYS2XP+BdnHdzcCLYUh83KBnQhj0f/DVRxNkAmEaZlspe631TUN08+98Ep4IY+iMYk
	 RkNyuOZTdK/st3ht/BsIcQBeiTQyXuUgPa9ZEnUaXRdBTsis+sVJZ1lRStvEzuPi1Res9
	 K7y/qw5yIQYVxoNbtir2fUqFDgJu6vEb4seIZheOA8Qv/ljg2uTiavjHnTGyBmJC3RA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796113591;
	bh=2s4KlUy7kTwwkWYZZeXcz7ait5nlGL8rbzBtBE+cXE8=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=k5J7bNpgF+ihHQX825NhP/GLf7tvW1NLz0zuanoD0v0rBz/eG5I8n7etwqAp6YBqH
	 CAz23DF1ZJdqxeArnCRS3WwJerLclbQvykQ74bQN9bYu+Z3bRt8y3THKahhF6+I5cU
	 qWdVAV58/XVHOkQpbtruKWxXehGcfYVhgyfaVnDrM2iI9rBr2a/80g1RW0qKgsZTK3
	 ePztFRpvWWVYjpMmS2DqsxiuIVl3kW0u7k1uZlLNG3HLeCA0ZSKU62yXmpAJvjKxb9
	 Fcngyo39H61dXjswju8GSl+GY0pnRg/j4IeMKodgb/w4CliWAIHRv4FbRYGyrlsABw
	 RaJ9om7JBkODQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7819D4063E;
	Tue,  1 Dec 2026 08:26:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 09F4D373
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 08:26:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EFCFF6083D
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 08:26:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id huW5WywheZkU for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 08:26:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1B00B60671
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=180.76.5.236
X-Greylist: delayed 125 seconds by postgrey-1.37 at util1.osuosl.org;
 Tue, 01 Dec 2026 08:26:22 UTC
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=baidu.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256
 header.s=selector1 header.b=DGj90PMr
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=180.76.5.236;
 helo=outbound.baidu.com; envelope-from=prvs=md17896dc8d3=lirongqing@baidu.com;
 receiver=<UNKNOWN> 
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1B00B60671
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 08:26:20 +0000 (UTC)
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S
 . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Dave Ertman
 <david.m.ertman@intel.com>, Daniel Machon <daniel.machon@microchip.com>,
 <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH net] ice: Fix uninitialized ndlist in ice_lag_rebuild()
Date: Tue, 1 Dec 2026 16:24:02 +0800
Message-ID: <20261201082402.2986-1-lirongqing@baidu.com>
X-Mailer: git-send-email 2.17.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: bjhj-exc10.internal.baidu.com (172.31.3.20) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
 s=selector1; t=1796113452;
 bh=2s4KlUy7kTwwkWYZZeXcz7ait5nlGL8rbzBtBE+cXE8=;
 h=From:To:CC:Subject:Date:Message-ID:Content-Type;
 b=DGj90PMrVovAvhR9X979APOdNrxpdIX0s0TJWSmhvjXOBdvz9xliI3L/2pVHhRvXS
 5l9QgrGdFs6DrWdPOfQmvQsNJ/ne5uxkIC2nd+32+3bCVL5cFGtsIwhe8mGi/A8qbv
 YoHXHdIUN+5fnB3dzDLogadG5i07bvyI8hD6seZwLZAJaM7aQBiUxbHDH0RUqDz17q
 OChme5PUCX6PFf2zgdykqVAVDsIEM141FSMgm+6EUgmHbsFeb+wqYu0sXaloo84ncD
 C5C9Jvn0FHqXsWcz68pf8r1lveoX2AKXO4hT9ZD1jDRtIb4V8eP7F9D39VJZACcOwZ
 Seht9AcVbxi1w==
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Li RongQing <lirongqing@baidu.com>

ice_lag_rebuild() only populates ndlist when the local interface is not
the primary interface of the aggregate, yet it unconditionally passes
ndlist to ice_lag_destroy_netdev_list() on exit. When rebuilding on a
primary interface, ndlist.node remains uninitialized, causing the cleanup
path to traverse garbage stack memory and pass invalid pointers to kfree().

Initialize ndlist.node prior to acquiring lag_mutex and checking the
primary interface status so the cleanup path always operates on a valid
list head.

Fixes: 3579aa86fb40 ("ice: update reset path for SRIOV LAG support")
Signed-off-by: Li RongQing <lirongqing@baidu.com>
---
 drivers/net/ethernet/intel/ice/ice_lag.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_lag.c b/drivers/net/ethernet/intel/ice/ice_lag.c
index 08a17de..18b11ef 100644
--- a/drivers/net/ethernet/intel/ice/ice_lag.c
+++ b/drivers/net/ethernet/intel/ice/ice_lag.c
@@ -2706,6 +2706,8 @@ void ice_lag_rebuild(struct ice_pf *pf)
 	if (!pf->lag || !pf->lag->bonded)
 		return;
 
+	INIT_LIST_HEAD(&ndlist.node);
+
 	mutex_lock(&pf->lag_mutex);
 
 	lag = pf->lag;
-- 
2.9.4

