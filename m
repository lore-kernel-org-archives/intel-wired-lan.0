Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E818F606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 08:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Mb+gZTgN;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zF45aep9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C4C7E409F1;
	Wed,  9 Dec 2026 08:12:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YWMsVn02l6bf; Wed,  9 Dec 2026 08:12:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 160F240599
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796803971;
	b=SrEthvWzdNPwBWgkEUbW1zxkVNOruYX30Vii34oxeaF3eOtdvx/wpzZtPEC2FUFtDnyW
	 7FmeW6Nz7aO2krKx+PbFK+vtlFrjdch2jxMHHJun7FJCLwQziRzmR+bDmxVaJ54KrkfhO
	 /pizaS0yCql7ku3OYwLBl2tZz+z0u5+yWwyDzc1SSHn36CBkvk9UX7bGw66TqH42iNeE2
	 6kpDNuM8+QX5zPmJERWMCWw5Ti67N2Wn9cBxIcn0FhWOXYsS3bqjdT0O7k7bDh8Y+8iij
	 Jd3vyJoPo4LHKqIeaBLR1UNQFaYK4f1jUxExW2zKQsHEYD4UvNLYXuxSie8nMI5as7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796803971;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=1uA49jT6H168Q8JNuM0XRdZzBhOKQxF0s/rSqtw6yNU=;
	b=LjvB/QPC+USD7eo2/HD8n/UHoi0AcGFlv0ohvMgoLHS1vNnfATZdJkePkLPga6B6Rm2B
	 TKQ6B/tkXkfjUI5CsMcLDARYNjIkdxubd0V+eNQMwDMatAQ1SL7DTYC8X2vSK8vgb9I1B
	 3LbVWDxSZ07pSymgaVd/TF9NsWFejWd2BKuYqtUesMbE5J2SIAEChe7L3oA61lM5deCLV
	 JI3eU9sVrvJv98dHXITTGhyGsH2X1tp+FG+GMTEVeFynh151+n/YmtN1H3C/20mDbVNh7
	 oZ0YrEhIS+q3uifSlJ01ewT2yeQKPvF6UNujcDedCMiniwt3RUC0/mxYXhjtOGeTLCQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796803971;
	bh=1uA49jT6H168Q8JNuM0XRdZzBhOKQxF0s/rSqtw6yNU=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Mb+gZTgNjSroSiMDzwDk4rO6tfvFq45VDDft4majTi6rDXk/oTFF82k3rMas0Tn77
	 YbxNosTTKIC34Zp7/5X7y+xUPO2VYyTJF0wS98kv4jTQ9OusO3ioBx9GaC3QrEXb15
	 jgvgwD3jjAmScMJ2rcJXkAq8ci1iloixFpeEQqjCzl/9rHjkDDGiugIC7TzkSXqmx1
	 OdpRVXOueWQcOgERY3V4rcvzC9uME+D8fN8Sz3Us/1eCNQXbxj+pIwe64qBcG9NO2G
	 wjK8vkaaX1XaEEhvkEPbpW76koeA9F1EhI13+tVRiiUyOYJ8H7tg9SVmhrDrKHMB1V
	 GL5ECc6aXJAhw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 160F240599;
	Wed,  9 Dec 2026 08:12:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 784309E2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 08:12:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5D2CA4009C
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 08:12:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hsPlGb8liNgi for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 08:12:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E7AF340076
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=zF45aep9
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E7AF340076
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 08:12:46 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 3B80C1A19CF;
 Wed,  9 Dec 2026 08:12:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0D8D9601DE;
 Wed,  9 Dec 2026 08:12:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 15EC811ED05A7; Wed, 09 Dec 2026 09:12:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796803962; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding; bh=1uA49jT6H168Q8JNuM0XRdZzBhOKQxF0s/rSqtw6yNU=;
 b=zF45aep9yIqbhiePFhYfKEeBcs77FzJREh6ibTLxVhqj2r+kAz+5qefjYc9pCEEE03FpF8
 MF3jiB2fsLBp/4wU0+EUARGiICcJbJCEnN0na7NblfHWaQppLB1Jtf+lPFYgejz8Bt3uLN
 Cy9e3ldOOqRzbZVgMTEGAk3If4CqtkE9c9w/RrpN6PwNWZMmEfVfwGqM6YL07AKJaVLshK
 FvwJe0MUO+Pq5PA9cinQt8iXJfMwr7F5x4g3tb/cn4B78AqJE6PkdwBh6weXN4TrI+SMB4
 K1Qbs+wW8GtnIdqr3tD4ehS72RDgqyzv3VY1+xWBlo5sEmmrLjeI1qKZGM/tDQ==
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
Subject: [PATCH iwl-next v2] igb: report the EEE LPI counters in the ethtool
 statistics
Date: Wed,  9 Dec 2026 09:12:31 +0100
Message-ID: <20261209081232.54935-1-maxime.chevallier@bootlin.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

i350 and later seem to be able to report LPI counters, as clear-on-read
value. Let's report these through ethtool, as "tx_lpi_count" and
"rx_lpi_count".

This was only tested on i350-T4, these values were found in the out of
tree driver and tested with multiple stmmac-based devices to validate
the counter report consistent values.

i354 doesn't deal with EEE in the MAC, but relies on its PHY for that,
it's not clear wether or not the counters are available on this platform
so we don't read them here.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
V2: Only read the counters on platforms that seem to implement them.
    Note that sashiko recommended clearing the counters, but the current
    implementation mostly clear base counters, let's leave the LPI out
    of that list.

 drivers/net/ethernet/intel/igb/e1000_hw.h    |  2 ++
 drivers/net/ethernet/intel/igb/e1000_regs.h  |  2 ++
 drivers/net/ethernet/intel/igb/igb_ethtool.c |  2 ++
 drivers/net/ethernet/intel/igb/igb_main.c    | 11 +++++++++++
 4 files changed, 17 insertions(+)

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
index c75d78badf71..c5a3b3f8b2b5 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -6936,6 +6936,17 @@ void igb_update_stats(struct igb_adapter *adapter)
 		adapter->stats.b2ospc += rd32(E1000_B2OSPC);
 		adapter->stats.b2ogprc += rd32(E1000_B2OGPRC);
 	}
+
+	switch (hw->mac.type) {
+	case e1000_i350:
+	case e1000_i210:
+	case e1000_i211:
+		adapter->stats.tlpic += rd32(E1000_TLPIC);
+		adapter->stats.rlpic += rd32(E1000_RLPIC);
+		break;
+	default:
+		break;
+	}
 }
 
 static void igb_perout(struct igb_adapter *adapter, int tsintr_tt)
-- 
2.56.1

