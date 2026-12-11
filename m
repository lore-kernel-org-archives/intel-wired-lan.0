Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D6A606A31D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 08:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=etfXO2Iy;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yf5FENFq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C2A7A40A8C;
	Fri, 11 Dec 2026 08:32:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KdbZYTiVU3cl; Fri, 11 Dec 2026 08:32:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2051F40AFD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796977924;
	b=sFsfliMKQpcCiEq/RA/Kr5dey747PBabJiSeLJ/EB/UKR8mW84vj8uRARry0EekDosma
	 IKEWOfUYSK2d3xftb1UV8wjn8WJdIzXxcfTQ9jDwAOUOpH8uwom63bQyFVaf/qrs920cJ
	 8dQiefVBv30EwCQWVUOUopGccf8Yxv4/4ed9Zn1JuTZ0l1xFA+zTsoIeqxab6Hc1TNSEd
	 r6w4XD4SmeAu96klCVTbRYh8mfXb/ohKAGy4nTP5Ih+63XTw9IpdBmaXW+ZMp341oZvSH
	 6m3wOcGCqHTsCFCt6G9abd5uOCHTZNJlqK0btUFrvRggluxYFNJpDPrWAmhNApXb49w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796977924;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=D92vD2LXfJLRfbCs3m8YDljcwvlS9QQxFSbsTnZKu2U=;
	b=SlZP/qTScGgYP5TVK9y4p5WgVpdjiagN3nOk7uuBnroa9iog/i/kqVXYAA19+hlXb4Cq
	 Affmizoi6fYJDY6Rd/+lvkgfKDBz4i+tRtC3k3MdhIpk+Os7cXNyqH1S+79wHPuZZ1WeP
	 AW8byLqyAPkuRt7jF5xXnqnsGcq/Xndt8E3INPz2bKxmOcDakr5M4EOcgwxWYa8fyWX6T
	 dWJIQRcbq6TQ0jivPqMbe93riJZCRezu5/OxWf+5u447PllLsRkHYk+lg48NlGbesDsuU
	 HV03v4QetY+5UWiIBl/MdYB3U37apIBXNuBMxdM4P/NhGsCT/2FZeoZtNqyaJYk1LZw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796977924;
	bh=D92vD2LXfJLRfbCs3m8YDljcwvlS9QQxFSbsTnZKu2U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=etfXO2IyvnqLQ4p4VKvpd3+RPoF0d6XkW3LbVNnZvFH13HLyEgRkxUh71HFsXGHac
	 id79mi98glbUw26R5SfNxIiOxJ04qAsO/vzxRgtXIUQa8FlXHqb+DudvhXKbRpfzV+
	 zUEpO5Tw2SwEP8JRPiuKgteo4sLA5BgcqAcsQ5ye2WkNVgozISemGHmxi/QecX8ZXg
	 QZvPQKRT8OW0wzJI6z11GnIsoIu16IV89/in9N0CwqGCeiTAM6cIbZyIvlnH05Ltd5
	 AZNIfuPRM5PzhPnFzX2NBo343UeP33kzIeKlLWUcIjmOTRiUz5hHMxjTJJZ9hNo7cw
	 PPw7PDfQP7SBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2051F40AFD;
	Fri, 11 Dec 2026 08:32:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 22620372
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:32:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 07D7D80B5F
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:32:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ewvrAaUZKC5h for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 08:32:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 27E5980A8C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=yf5FENFq
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 27E5980A8C
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:32:00 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id F36914E4196A;
 Fri, 11 Dec 2026 08:31:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C1B2160223;
 Fri, 11 Dec 2026 08:31:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2E91511ED13BF; Fri, 11 Dec 2026 09:31:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796977917; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=D92vD2LXfJLRfbCs3m8YDljcwvlS9QQxFSbsTnZKu2U=;
 b=yf5FENFqp6qkQ6rh8l/7z+2mupTpY76b1wdmw/OHl9r5N3QTvtNceU7rz2y99nnecLeIyy
 Gp2HmIdseEPZqQ3NqMlMTu/yIZXyDqK+IcDJowx2e/1bIufooZxCtdNgB3u2NYq37Hq0k9
 5SqwkAyPq9jiCHuCMzGkI3nWsmGgShwb79p7naT42MmOPN69SffwPwMGYVpxR+Zc+k2tZf
 F59sLd817Mr973ETLx3D4y0AEz2v9YIX0mIDhZYJupxKT0LS5O/wI7A//C7Ux7bez+WOeD
 /0bDVL6rfrQvr3lM5SMRp72iwIbWDW8GWzzMagj0w1s1Ue7mEKxAJ3a8fC7bgw==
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
Subject: [PATCH iwl-next v2 5/5] ixgbe: report the requested pause settings
Date: Fri, 11 Dec 2026 09:31:41 +0100
Message-ID: <20261211083142.186032-6-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211083142.186032-1-maxime.chevallier@bootlin.com>
References: <20261211083142.186032-1-maxime.chevallier@bootlin.com>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When pause autoneg is on, drivers are expected to report the user
intent, and not what the actual pause params are currently used by
the HW.

This is the behaviour phylink uses, and that the ethtool pause ops
expect, failing to report that cause the pause reconfiguration to be
skipped if the user asks for parameters that the driver is
currently using.

This may seem legit to report what the driver uses, but we have to keep
in mind that Pause autoneg doesn't always resolve to the user intent.

For example:

 - locally, user asks pause RX on TX on, autoneg on
 - We advertise Pause
 - The peer advertises Asym
 - We resolve to "rx off tx off"

 - User changes pause settings to RX off TX off
 -> this is what the HW already uses, we skip the reconfiguration, where
    we should actually have reconfigured as we need to stop
    advertising "Pause".

When pause autoneg is off, the requested mode is what gets applied as
well, but fc.current_mode is only updated once the link comes up, so
report the requested mode in both cases.

This was found while using a 82599 (X520) as the link-partner for the Pause
kselftest. A similar issue was found on IGB, hence the similar commit
log.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
index f052da4c948c..075b91fbbe1f 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
@@ -558,11 +558,11 @@ static void ixgbe_get_pauseparam(struct net_device *netdev,
 	else
 		pause->autoneg = 0;
 
-	if (hw->fc.current_mode == ixgbe_fc_rx_pause) {
+	if (hw->fc.requested_mode == ixgbe_fc_rx_pause) {
 		pause->rx_pause = 1;
-	} else if (hw->fc.current_mode == ixgbe_fc_tx_pause) {
+	} else if (hw->fc.requested_mode == ixgbe_fc_tx_pause) {
 		pause->tx_pause = 1;
-	} else if (hw->fc.current_mode == ixgbe_fc_full) {
+	} else if (hw->fc.requested_mode == ixgbe_fc_full) {
 		pause->rx_pause = 1;
 		pause->tx_pause = 1;
 	}
-- 
2.56.1

