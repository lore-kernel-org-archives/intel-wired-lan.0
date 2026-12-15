Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E41606A32C
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 18:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=2JAOn3Rn;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JJ7FA8HN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DE83740E14;
	Tue, 15 Dec 2026 18:31:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8vuQemwcD8Y1; Tue, 15 Dec 2026 18:31:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7A77B40E10
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797359460;
	b=CIBx6NMfswXeWs4He/d+fATjl47YifnnZy4PCPvtbx8L181V29CiG08aajA6dqS/HzCA
	 bosxIIS+vILhNOPfIcUBn1q99u/3fb+tfezfsOOE4zT8SLxUSgJtC9fjqXJXdUX/9o2hR
	 Iz2728JBFjAZ0AVVpVppTFBwk+KLWQRQFOkWsN2ESPo118jNrOACwqTMZNpTICiSH70Gr
	 JhlFBRfKXbi86XlMjYMRUm+L96bt9epKH6qHjj9q3qP38dst3hG+bYjqEEqU1rdRSSKbr
	 kiqy4YfIxqaOP+daUfQe1wfPHm2ukSJMyzZu7LskiwsvFCV3QLmRJOAKkzJEYJ+YuvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797359460;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jrlKJa1UlXHHsuQDHF9G/rmp2xtOw7tSZfkiixZx/uA=;
	b=Bmu40NMnGkzPg0/YXyTdRzONrqtXjhGW+YRWFe0RHIUUxJYIj5LF8eIEsNQ825iGLPEZ
	 YpNuCcxHoUO7X1vof0/eGBhBUbWr2rxALaTPyBH/2cpVqiEruTVgkRUA4tTsTQzGSGuh+
	 0WapqaljZ9bGVLv5M7zmFxCYH9S/UJ4BLQ4DqZ/nVrMZtonTlplvbCsmgEnrXG9vKIVQS
	 J8vSiuziE81eYgKyklcey4NeYAqgpzB041N8KZVXCxUZUcbNs65DyrtL9E4f4p2f+IpFE
	 wnTMLA2IOiPZ3Qq/6+ImCtxpTgvef6VtFgsXXVvvJuCIYEKyevM/+s/BIOBuoIFsVDQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797359460;
	bh=jrlKJa1UlXHHsuQDHF9G/rmp2xtOw7tSZfkiixZx/uA=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=2JAOn3RnGXuCj5pLvvliUlBXsA93RP8auWfR2KhFBPsx1uMrYgGC1rzCL3M/TuSwI
	 3fUQFP4b2KZngvZTSypj+gZ2d0kkYbUyMf0yxEBtwj3Fxo6ieQQhczBQ9dbE+q5IB6
	 I6dmywD7b0F2LQNeJLcpnsnzYO/+74P+FNbvwIAfjmnohoaho32+Z+RzzQmKtUQtW8
	 P2Es28rpRhTufw7GoBqusq+l5P+hY2apaLAvgsMB+C04YF0xfN+RDPlSEnkzvkxr+6
	 O5wnSHjBS2V7TFMUOyMRXqqe70MEW6DVCAl+OcA7VKqXl5JCFb6MuuCm7b8HYuWNjH
	 dlcOtkAxM2tzA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7A77B40E10;
	Tue, 15 Dec 2026 18:31:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F5C1D7
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 18:30:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 84A20400D8
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 18:30:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MhNZMLiuv1RS for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 18:30:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E86CA400D0
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=JJ7FA8HN
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E86CA400D0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 18:30:56 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 05A65C07280;
 Tue, 15 Dec 2026 18:31:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 318E060498;
 Tue, 15 Dec 2026 18:30:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 88E1D103C158F; Tue, 15 Dec 2026 19:30:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797359448; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding; bh=jrlKJa1UlXHHsuQDHF9G/rmp2xtOw7tSZfkiixZx/uA=;
 b=JJ7FA8HNamZS/LeT9z0jK7LvxnEH9DLCelOkyqgT8Sj9zcUmxNSskvhSbdW17BewQPw+VE
 8eBYhFP1Zqtk/xdVVoKEI//YnaVJg1UM0xyDTVWAr6p5FSb9mnA/kJIrWysPFWaYP3iXAO
 8/qdzmR+HjlnozFqQC3slJHzSwVxjMVj42sKRrMI7NEVN+xrcfYj3/XaFDYCV4eDaCNFIB
 wI567Bq9b1ZoYJx/HucpBSpZpeLtg1jbX58712F8MRNq7iaucjIwbTcPdpwJoXJ3wSoOAq
 MWPtlo3DVjEtWvVfmD8X4hu7dJlu8lX3yxdN+Db3KHshHlhM7bpqghQZ6YZCvw==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 matttbe@kernel.org, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, thomas.petazzoni@bootlin.com
Subject: [PATCH iwl-next v3 0/3] igb: more Pause support and reporting fixes
Date: Tue, 15 Dec 2026 19:30:36 +0100
Message-ID: <20261215183039.529753-1-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

This is V3 for more flow control updated on IGB, found while using the
device in the stmmac CI environment.

Patch 1 is new, it makes so that the default values reported are in line
with the HW setup, based on my understanding of the driver.

The other 2 patches are unchanged.

Thanks,

Maxime

V3:
- New patch 1, to set up flow control even when the PHY reset is
blocked. Without it, patch 3 would report rx off / tx off on these
ports. Not tested on a port with the PHY reset blocked.

V2: https://lore.kernel.org/netdev/20261211081844.185011-1-maxime.chevallier@bootlin.com/
- rebase on net-next
- Reword commit log for patch 2, no other change

V1: https://lore.kernel.org/netdev/20261208151945.33686-1-maxime.chevallier@bootlin.com/



Maxime Chevallier (3):
  igb: set up flow control even when the PHY reset is blocked
  igb: report asymmetric pause as supported
  igb: report the requested pause settings when pause autoneg is on

 drivers/net/ethernet/intel/igb/e1000_mac.c   | 21 ++++++++++----------
 drivers/net/ethernet/intel/igb/igb_ethtool.c | 18 ++++++++++++-----
 2 files changed, 24 insertions(+), 15 deletions(-)

-- 
2.56.1

