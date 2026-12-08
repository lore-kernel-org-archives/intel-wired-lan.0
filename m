Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D068D606A32F
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 15:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=7XjYOrNJ;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Zlg4X3m8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AE1A160720;
	Tue,  8 Dec 2026 15:40:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P71sl2xPHfEb; Tue,  8 Dec 2026 15:40:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1F9686088B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796744441;
	b=hubsKx9uCqYLGmuEVM1r0ad1U9TPPnTRFNSEfEC0jjz+yaJBslqC/MwONhf5YMQRqRd3
	 i/h2z233Gk7zEN44SwSr0ssAwVFOYO4wOnK6dgwCEtmPo20fXlSpob/iLnnYND2K5iPOG
	 Pqm+shGVSrQVSoKl4HLVAfrZb+8RcXxFkvhRnTbRQ2FVXTKEvExBEYHDa5nSXQ2X0gyqK
	 vaGFuQpOjgznSdkFpskcQ2dgATK6Byi/hap5qBKU51wPMdzuw/Fij7dCvNRNYb9mXOE7o
	 mdgwM3LdKAlSmVjZCZzSO+IXbGeVOstGzWcysxJRGc6X8xKy6XXrugnQsqWGwqqRT5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744441;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=uavqGNXFtNPovwXE4yClSzsCs4z8oBYWkv1pTHUkgD4=;
	b=l+NF3xFx//REsj/Gyqp7ofEFSMNDgYOz1ndG762yDw3HZ8ZIUwcDzf0QV7dnzjG9zI+T
	 qs13JgJILo7sH8nuP1hJA/l/uYMii+OazqZvD2qg9ff/bjQjiO74QCnT73SaZRRUZT/OO
	 nReWHACi6me0jaOR57lfe8EpcxDOI/Y5z8wwdEoP4G6yUa9Vxdn8uWjf8vNsxjnC9MfAX
	 pme+GrZ3b0Jetw/mEO0YGzkaa5MbtyjP6eddhoxKflGbTUVIno0OPEzosCXL0yIpNF4Iz
	 mbTOIjP5zARi6q/fvB5JTBuT5WLBH/nmRxZGkpqUZVfzpSszpY14wOFGkUVa6yBrEvQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Zlg4X3m8;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796744441;
	bh=uavqGNXFtNPovwXE4yClSzsCs4z8oBYWkv1pTHUkgD4=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=7XjYOrNJIbu+rpzQoG4QX0V7NflkXhqF+O6AU/8zUAFE/q2A1RVJ7xcM8NDISBly5
	 zS3eoMpWRfBOejLDKxWNzEgTzEKvyaDLNQeNMXZmUd3boI9iDJwg5bJe9QAS6SazWk
	 Gif2/AC2fwimO/VKrmUzuaBF1gTBy0ykq2icU0FRIcen0b8lKeTYqT+nsm8kq9F0CB
	 J3at58ZBAOLyq5nDUfpwaGqPPrJm6LxVPT6/u7A/jmE8W1VxcFh6eFdDVVE5aVpJB5
	 dAGeCZhAmyp2Qsx2VWGeyuC8Sn6NVGay8wnOkkx/2Lq13Vtc9yfa/DrzUCEYygg2NV
	 iPrDwXiV7k66w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1F9686088B;
	Tue,  8 Dec 2026 15:40:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DDAC91C6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:40:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EFFBF605E7
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:40:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F-aTlLH6Yv8n for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 15:40:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E5DF1605EF
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=Zlg4X3m8
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E5DF1605EF
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:40:31 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 8D5BDC08C97;
 Tue,  8 Dec 2026 15:40:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D787960259;
 Tue,  8 Dec 2026 15:40:28 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7B9CD11EA0861; Tue, 08 Dec 2026 16:40:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796744428; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding; bh=uavqGNXFtNPovwXE4yClSzsCs4z8oBYWkv1pTHUkgD4=;
 b=Zlg4X3m8aX0yUbI1q8Kf1XDIqhmcP27ju8pL55ecx8xRxkxJl6P/EMivECn98RCZDdjByK
 /iDrPLVMy8oUQ5xgFTob+q8C89lgmdCMovMyU/pxj5coYvjiAASCTZp2rcoK1qqZcX6PMT
 E3Vbhx1DcX8R3LKuwrZqOhi97tpyPvpTdk8XYatJe1uwg9uILSug4BMsTk1v0J2jxACSUB
 q8kjHHnWtXmZgcZ7jfI1b7jY+LT7D2ulAEz6t/Sa95Mbmpy48q8d+lr/siXUOaF79CmSUY
 a4Pyv7sjcPK83ZoHMXrQrCo2qaTAK/ORqmnOBr1dnoM8u0dY3EbsQTwYu5JC7A==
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
Subject: [PATCH iwl-next 0/4] ixgbe: Align the Pause behaviour
Date: Tue,  8 Dec 2026 16:40:13 +0100
Message-ID: <20261208154019.39592-1-maxime.chevallier@bootlin.com>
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

Quite similarly to what's been found on IGB, some inconsistencies in the
ixgbe pause handling were discovered when using a X520 as a peer for
stmmac kselftests.

In this case, I was testing dwmac-socfpga + Lynx PCS in 1000BaseX mode
by connecting that to a X520 board I had lying around, it was the only
PCIe card I was able to use reliably for most of my fiber tests.

However, the Pause handling is not aligned with ethtool's expectation,
the phylink behaviour and the recently introduced pause.py kselftest.

Let's address that, I've been running these patches for around a week
now.

Similar to IGB, I'm targetting -next here, this behaviour was also here
for a while and is user-visible.

Thanks,

Maxime

Maxime Chevallier (4):
  ixgbe: Take the user intent into account when pause autoneg is on
  ixgbe: advertise symmetric pause only for full flow control
  ixgbe: report asymmetric pause as supported
  ixgbe: report the requested pause settings when pause autoneg is on

 drivers/net/ethernet/intel/ixgbe/ixgbe_common.c | 14 ++++++++++++--
 .../net/ethernet/intel/ixgbe/ixgbe_ethtool.c    | 17 +++++++++++------
 2 files changed, 23 insertions(+), 8 deletions(-)

-- 
2.56.1

