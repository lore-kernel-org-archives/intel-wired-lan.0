Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3FBE606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sun,  6 Dec 2026 11:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=VDd/xRe4;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yujoW6Gv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 665A0406D8;
	Sun,  6 Dec 2026 11:58:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WM9-tmDBO39q; Sun,  6 Dec 2026 11:58:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2D3FA406D6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796558331;
	b=r9N5XJgHCt21H2HfYCdu4I3z4pOxVdY4OgwO39lW3kHsHZF7FSWoT3utz+5VzndUDeJ4
	 5sjhKoUrIg4yzDQ8o5UQlyJdCBw8YI8Smn5sN7gpGELmGfYgp6HmpO7XNzRkMMQM0fmr/
	 RPHdG47o+a4nJtJGkQYtOkLBm1KtOHrBUUWyLS5iTKN0y7unve1eZ84YGUdv7/xnm2ETI
	 yGAP4gtlpXO7oDyXYsyE7bqAcBO8qzKodjBD3WiWUUl1dvQva8hfrCNJskKg5GdKbn7mZ
	 cRZNopqkMbc0dhIVTaT2F4aKdfTryzG+nPDOAzGipLs5RPZKWovNoHHLz7MjrUc4erQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796558331;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=z6hE1S/4f3UtkOPUir0hzJq7Usf+Z2vt3yhf7+uCZAc=;
	b=F3XSFrHvvHWJbER8ZEU8a9lnGTmByxU19+Ia6zJixT+KAtKWV15yYkQiX4YZkebu4sLk
	 wgcvuf6cLwzjZst83WXmI75DeXjaGHKqhzipfYx0YIQtdZy4XRFrJNSsYSTQgaB73lP2S
	 41Jih1ZvKEqWLAIdXM4nuK8S3mK0fDBF3U9SkaI3vClMZmFZntPH+PethCz8x6wuiESew
	 RAYtXDJVZjKEfwOWKXIQg33a0318vuizm65UUXN0NxuPIdwzW1udFhId+bMxrRE4Rud51
	 lVXH2N/zM5R+Z4sBDlEwfETX8w+ov2i/v7/OkV4ALEd/Bz/0bYTjjG+X0scsrzcc7yg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796558331;
	bh=z6hE1S/4f3UtkOPUir0hzJq7Usf+Z2vt3yhf7+uCZAc=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=VDd/xRe47Gf62y1gMiIjo4wu9vf95yWsn9+hpi/Pr0nEKN0kxFgiQqwFI02T6MeJJ
	 gZM/7yx+7P1wsRX8MDGK6085k83PscTQ1e5u8vhGY4QZTKCv+jlw4o9yt76a0UP9iw
	 c43wqSSTzOr6abcZZiGqnTiesZuurcmlPgY9FfqCKvxmaRnzLdKDNhnadOzoEnQrBa
	 UNkaJyh789TiqflSYt2MSuOreJmLGBLygpS3Q9y0fT7OHcoGd5a1vpafjSKDQk/SJ5
	 iQuiCxlvOwKFmFTPcHcGA1Hquy9sGDRgHnmdaR+HKxtCF7I5GKe1p+hPs3lw2EmBKa
	 Z0aT/7hrrcU+w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2D3FA406D6;
	Sun,  6 Dec 2026 11:58:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3AED02BD
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 11:58:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2077180DE7
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 11:58:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DeVCF-I5jgZ2 for <intel-wired-lan@lists.osuosl.org>;
 Sun,  6 Dec 2026 11:58:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D06A680D60
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=yujoW6Gv
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D06A680D60
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 11:58:46 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id BCE794E418DE;
 Sun,  6 Dec 2026 11:58:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 88595604C0;
 Sun,  6 Dec 2026 11:58:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1652211EA086E; Sun, 06 Dec 2026 12:58:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796558322; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding; bh=z6hE1S/4f3UtkOPUir0hzJq7Usf+Z2vt3yhf7+uCZAc=;
 b=yujoW6Gv3zmymwPp54jnJ1hhVDiEhUguD97sHBVFfY1yt8bdh5Yyfge1gtNceqZPrJej5D
 IRcXX69ee6B4OXhH6wUWgS37wJ3QC+3H78IrbY2lr9Bgo8SxWwFaS+VMTJDJIgcWricCMw
 KIJrhgpwFlCzHpHRE+Qvab94wN0mwdbd5SgVDkRcaHOd8pQgBWnHLmnGzeyMZEh+cKLXxa
 44SXL+YzKtO1krgBx+oh0PdoriWBjRZGLpUsSI6dLeXY7VJr6Ek/c6XoZ2iwt9t/pQ6774
 uCRUC8wCJaYmrv18FHFBVWsPvRFb20ye66ymI/nNta+PQmW0+COiUywKYmJ7vw==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Oleksij Rempel <o.rempel@pengutronix.de>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, thomas.petazzoni@bootlin.com
Subject: [PATCH iwl-next] igb: report the EEE LPI counters in the ethtool
 statistics
Date: Sun,  6 Dec 2026 12:58:32 +0100
Message-ID: <20261206115832.85773-1-maxime.chevallier@bootlin.com>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

i350 and later seem to be able to report LPI counters, as clear-on-read
value. Let's report these through ethtool, as "tx_lpi_count" and
"rx_lpi_count".

This was only tested on i350-T4, these values were found in the out of
tree driver and tested with multiple stmmac-based devices to validate
the counter report consistent values.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/intel/igb/e1000_hw.h    | 2 ++
 drivers/net/ethernet/intel/igb/e1000_regs.h  | 2 ++
 drivers/net/ethernet/intel/igb/igb_ethtool.c | 2 ++
 drivers/net/ethernet/intel/igb/igb_main.c    | 5 +++++
 4 files changed, 11 insertions(+)

diff --git a/drivers/net/ethernet/intel/igb/e1000_hw.h b/drivers/net/ethernet/intel/igb/e1000_hw.h
index 44111f65afc7..f38e8e130517 100644
--- a/drivers/net/ethernet/intel/igb/e1000_hw.h
+++ b/drivers/net/ethernet/intel/igb/e1000_hw.h
@@ -245,6 +245,8 @@ struct e1000_hw_stats {
 	u64 o2bspc;
 	u64 b2ospc;
 	u64 b2ogprc;
+	u64 tlpic;
+	u64 rlpic;
 };
 
 struct e1000_host_mng_dhcp_cookie {
diff --git a/drivers/net/ethernet/intel/igb/e1000_regs.h b/drivers/net/ethernet/intel/igb/e1000_regs.h
index eb9f6da9208a..288e4d835246 100644
--- a/drivers/net/ethernet/intel/igb/e1000_regs.h
+++ b/drivers/net/ethernet/intel/igb/e1000_regs.h
@@ -272,6 +272,8 @@
 #define E1000_HGOTCL      0x04130  /* Host Good Octets Transmit Count Low */
 #define E1000_HGOTCH      0x04134  /* Host Good Octets Transmit Count High */
 #define E1000_LENERRS     0x04138  /* Length Errors Count */
+#define E1000_TLPIC       0x04148  /* EEE Tx LPI Count */
+#define E1000_RLPIC       0x0414C  /* EEE Rx LPI Count */
 #define E1000_SCVPC       0x04228  /* SerDes/SGMII Code Violation Pkt Count */
 #define E1000_PCS_ANADV   0x04218  /* AN advertisement - RW */
 #define E1000_PCS_LPAB    0x0421C  /* Link Partner Ability - RW */
diff --git a/drivers/net/ethernet/intel/igb/igb_ethtool.c b/drivers/net/ethernet/intel/igb/igb_ethtool.c
index e663123451da..61919292ac11 100644
--- a/drivers/net/ethernet/intel/igb/igb_ethtool.c
+++ b/drivers/net/ethernet/intel/igb/igb_ethtool.c
@@ -69,6 +69,8 @@ static const struct igb_stats igb_gstrings_stats[] = {
 	IGB_STAT("os2bmc_tx_by_bmc", stats.b2ospc),
 	IGB_STAT("os2bmc_tx_by_host", stats.o2bspc),
 	IGB_STAT("os2bmc_rx_by_host", stats.b2ogprc),
+	IGB_STAT("tx_lpi_count", stats.tlpic),
+	IGB_STAT("rx_lpi_count", stats.rlpic),
 	IGB_STAT("tx_hwtstamp_timeouts", tx_hwtstamp_timeouts),
 	IGB_STAT("tx_hwtstamp_skipped", tx_hwtstamp_skipped),
 	IGB_STAT("rx_hwtstamp_cleared", rx_hwtstamp_cleared),
diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index c75d78badf71..985d23050ae9 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -6936,6 +6936,11 @@ void igb_update_stats(struct igb_adapter *adapter)
 		adapter->stats.b2ospc += rd32(E1000_B2OSPC);
 		adapter->stats.b2ogprc += rd32(E1000_B2OGPRC);
 	}
+
+	if (hw->mac.type >= e1000_i350) {
+		adapter->stats.tlpic += rd32(E1000_TLPIC);
+		adapter->stats.rlpic += rd32(E1000_RLPIC);
+	}
 }
 
 static void igb_perout(struct igb_adapter *adapter, int tsintr_tt)
-- 
2.56.1

