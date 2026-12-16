Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7320A606A68B
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 07:22:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=0V7ydrLv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5772240EAC;
	Wed, 16 Dec 2026 07:22:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QnIJ5LNWN3UA; Wed, 16 Dec 2026 07:22:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4E7A940EB1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797405755;
	b=oM5Fb9b1qbnOjzQRIf3oqmX8ki2m+n0nYw9tbfss0IsgywDOevI54pGR9EV2vAmwVUBV
	 Utf5WS3tL31Wqrr70plT+9XvGdZ1ZVlXFvSS7RcFM8Mqu7V0H1NFlr9RR+BMn+K8TFLGQ
	 NPv5EiL58UlI6yD54qFyjf4a7Yo5d58vhe+JKau1Yo7WyQ1HLdV3vB5KhIkpYNVBg6hXQ
	 qGC7fPoG75pcofIT8GJFTnxR/JgfmuUoIyTeJb8Ge/woIkPoq4H3/1sTC2lCgoDk+qmpm
	 pfVt8p7STL2157y8Bi7asxnLeFzG5yuapeO3pjEGtIFU1yOsoVkRaiLQE4Oxg9mwYUg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797405755;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=BE24ghsB7lW+LlMAL0HMQYjuhZMkL9xWjNz/+cx92ZM=;
	b=q9oexzuc9Xghbt4NrLDVyqdypmMhRBvjcN9cC9p9GBAlQcAxEbmH77sJeb6P7HvTXr8y
	 Cz41PmJqewsaSsNhDUHmpQHmBsWFxFQcjzZalZgdYAfl2EboMgKUs4qEU1zLvL4hgpC7F
	 3+ZdDR/bXCU2CWoB2m2Sh7JEePP7I8+d4NdVu4FCVHuiGOuzNtSHLS3g2A9Z69xC2mJPx
	 jazvMfXdSVQv3gX+QsO5+el1PxgHckcg28/PraT0PRcxF/0OhSDa3Tl/wbXHiEkSc3I31
	 DpJZDF/cbxg7cUXuhBx5/ZFswedAoxaYSKbs0UoVU15PJgGfduX/06xb8I+nnhTpG8Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=telaak.dev;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797405755;
	bh=BE24ghsB7lW+LlMAL0HMQYjuhZMkL9xWjNz/+cx92ZM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0V7ydrLvUVhcppAidJGSlOLwUGLdyZWzQXMRERBxZT1WYDwaIhMlb8gb5gzqWW4Pr
	 pTA/H8wCtoF7dCjmH21TRxBRLpBpkTSV8YF/IULCm4j0ePZ7DSbV2OQVTgN1B39L8y
	 Ma01ILS019WDQYFi3HME+CmaruHnghpcpOzm70xPojMk+arVCANW/In5QSRG7wHMdv
	 kPxavcoaauXr+yLlqFIC7hMf4IqoIGEQfgXo5AptIYft9PNS49ditnNrBC+PtVE/9R
	 5aMpbBgnShuo5aR9dwc7C3wurqzrgHSaSaX+Agj06w2j/K84E2ZdLwOYjOcVGM+J9d
	 EZWIapmL15JjQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4E7A940EB1;
	Wed, 16 Dec 2026 07:22:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D30AFD7
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 07:22:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B89C940EAC
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 07:22:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V2TlSXqEM5vc for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 07:22:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6AB8340EB1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=209.85.219.45
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.219.45;
 helo=mail-qv1-f45.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com
 [209.85.219.45])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6AB8340EB1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 07:22:30 +0000 (UTC)
Received: by mail-qv1-f45.google.com with SMTP id
 6a1803df08f44-921d59aa5d2so11052796d6.0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 23:22:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797405750; x=1798010550;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BE24ghsB7lW+LlMAL0HMQYjuhZMkL9xWjNz/+cx92ZM=;
 b=EBJe+cMa9UzGiLvaD98BfJ6UnQLtmktjEjzMzEEZnUcZTxY7x32PyCfY1LiPqyWA4o
 yILmezq4HZ0IIqMQIsdEgYEyyniUBrZ3iGP3cEvkOcgWRTwb1JVm4IJvdARrGQrKKuag
 tsw9VpKh/se6KCmoRP3fDZoejzeUWX/+lR51yMIwyf9WpNLC9Ke8cAtRyrBbLGcN3tjw
 V0P4EbyZVVjVsSDZZ75fCo3nJZUGg7qzAeoKO9bt/KeupWzTaKqHX6lWOjT0JNQJ00/X
 sMnNmcHiLFxFhFWItIqLr99o8TOR3YO6Zs/dj9P/uHt8HOV1dwYT7Egw28M5DZ3O+II5
 5zog==
X-Gm-Message-State: AB4q+uFS4FSq4lYPzYXbMeJsMgx0SUkDPQOMnlPHd2VEEAfW896WKnKD
 IheDaFPZSib+szjXy9NMqYI/3CZxLtueLz9/w0yAXBzifmXzzNQneU/n
X-Gm-Gg: AZFdTZeoLrHoMorGLB508LrW0MIKRsA4lcZkLo0qHZ3v2ynBHSqUttm5z23H2+0YHRx
 BUN/okBKq6JhnpAd36c00r5o0I7icof5PQbnVOTUDtsr5P/KjoyoXz4D8ZcmUHA2xDuIEq5d9+f
 SbM4N13aF+8jgJvYl+QtXjexSYCGtGQ/as2rP4zEUahKk3plyEnLCX346wsm3cP5BKqSVhgWJXB
 knWFBHvNDLdFGsEk/VopqzuqHSMO9k7vZBW8l918LANkZtNEGw+D1j1OEwx0DT5ByObvVd0s6gw
 N0/ZMgUSLd3yYoxIB6d/XrSqJ3Z5S2B0d+/dGIBzDSzY26Mf+IAYMBc0FAeEUT2O8XUPl8Cc1m3
 zaWks/m9AL+m7/NssRtoOseh7berUGPPUoeaTplVDEzge6Q30uvuR35/ki7LTq0gRDz4UlyEVhY
 kC83Gc18RX1cQCwsQYTL8NR7cKxYjMgxTMEMNBkByO4Jc2jQ3bbrnaEBUul9EUolJ+okMKyxhp7
 WvNAhATzOe/UwU3Mrg6Df19ykCIeUXsooKguUHP8+i9EYIprVDNbIlwUgDJapFKPOVJy9UwARaK
 yZRA1Ds+8zNE+bJy27gagbYkXA7T6MO9unykEzR7F2lVSDa3n2WtsCCbgCI8VvXXEtcBEseTRDV
 Lv8W5ONwdRWp4vjwGUxV6IlcGmc54Vc54xa9wapjckSYWZ8O1yDjBi3op6LUL9p3xNu2H9UWML6
 F1o16oIwHpDjoiAjn59ob4W1XpUIvzJJuD69mPEmeYYGEZZw==
X-Received: by 2002:a05:6214:4991:b0:924:3760:c8f1 with SMTP id
 6a1803df08f44-9243760c91amr23300496d6.51.1797405749735; 
 Tue, 15 Dec 2026 23:22:29 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([71.68.170.161]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9243581e516sm12852896d6.27.2026.12.15.23.22.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 23:22:28 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Wed, 16 Dec 2026 02:22:23 -0500
Subject: [PATCH iwl-next v5 3/4] e1000: attach a CE4100 PHY through phylink
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-e1000-phylink-v5-3-61d881e9e2c7@telaak.dev>
References: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
In-Reply-To: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If the device's OF node has a phy-handle, let phylink connect the PHY
when the interface is opened; the PHY can be on any bus. The MAC adds no
RGMII delays: phy-mode goes to the PHY as is, and the RTL8211E test
board runs 1G with rgmii-id.

If the node has an "mdio" child, register the MAC's MDIO bus with the
devices it describes, with a fixed-link as well as a phy-handle. phylink
is set up first: the bus is only registered with phylink, and a deferred
probe then doesn't register the bus and bind its devices on every retry.
An mdio child with neither property is refused: e1000's own PHY code,
which scans the bus for a PHY, would drive the bus too. With phylink,
e1000's own PHY accesses are refused, so the bus lock alone serializes
MDIO accesses and they can sleep while they wait. The bus is
unregistered before the MDIO registers are unmapped.

With Wake-on-LAN enabled through ethtool, phy_suspend() leaves the PHY
up when phylink stops, so it keeps its link for the MAC's wake filters.
As the MAC manages the PHY's power, resume initializes the PHY again
before phylink resumes, since the PHY may have lost power and with it
its setup. phylib doesn't quiesce the PHY's interrupt for a MAC that
manages its power, so this holds the PHY's lock, as phylib does when it
resets a PHY itself.

Without an "mdio" child or a phy-handle, nothing changes.

Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 drivers/net/ethernet/intel/e1000/e1000.h      |   1 +
 drivers/net/ethernet/intel/e1000/e1000_hw.c   |  63 ++++++++++++++
 drivers/net/ethernet/intel/e1000/e1000_hw.h   |   2 +
 drivers/net/ethernet/intel/e1000/e1000_main.c | 120 ++++++++++++++++++++++++--
 4 files changed, 180 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000/e1000.h b/drivers/net/ethernet/intel/e1000/e1000.h
index d01944eda1a17..9d98051a80a66 100644
--- a/drivers/net/ethernet/intel/e1000/e1000.h
+++ b/drivers/net/ethernet/intel/e1000/e1000.h
@@ -273,6 +273,7 @@ struct e1000_adapter {
 
 	/* structs defined in e1000_hw.h */
 	struct e1000_hw hw;
+	struct mii_bus *mii_bus;
 	struct phylink *phylink;
 	struct phylink_config phylink_config;
 	/* phylink's link state vs. MAC resets and TX enable */
diff --git a/drivers/net/ethernet/intel/e1000/e1000_hw.c b/drivers/net/ethernet/intel/e1000/e1000_hw.c
index f367b87938f14..1842fec4f16ca 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_hw.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_hw.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/iopoll.h>
 #include "e1000.h"
 
 static s32 e1000_check_downshift(struct e1000_hw *hw);
@@ -2837,6 +2838,68 @@ static u16 e1000_shift_in_mdi_bits(struct e1000_hw *hw)
 	return data;
 }
 
+/* The CE4100 MDIO bus is only registered along with phylink, and e1000's
+ * own PHY accesses are refused then: the bus lock serializes these.
+ */
+static int e1000_ce4100_mdio_cmd(struct e1000_hw *hw, u32 cmd)
+{
+	u32 val;
+
+	writel(cmd | INTEL_CE_GBE_MDIC_GO, E1000_MDIO_CMD);
+
+	return readl_poll_timeout(E1000_MDIO_CMD, val,
+				  !(val & INTEL_CE_GBE_MDIC_GO), 50, 3200);
+}
+
+/**
+ * e1000_ce4100_mdio_read - read a register of a PHY on the CE4100 MDIO bus
+ * @hw: Struct containing variables accessed by shared code
+ * @addr: PHY address
+ * @reg: register number
+ *
+ * Return: the register value, or a negative error code.
+ */
+int e1000_ce4100_mdio_read(struct e1000_hw *hw, int addr, int reg)
+{
+	int ret;
+	u32 sts;
+
+	if (reg > MAX_PHY_REG_ADDRESS)
+		return -EINVAL;
+
+	ret = e1000_ce4100_mdio_cmd(hw, FIELD_PREP(E1000_MDIC_REG_MASK, reg) |
+				    FIELD_PREP(E1000_MDIC_PHY_MASK, addr) |
+				    INTEL_CE_GBE_MDIC_OP_READ);
+	if (ret)
+		return ret;
+
+	sts = readl(E1000_MDIO_STS);
+	if (sts & INTEL_CE_GBE_MDIC_READ_ERROR)
+		return -EIO;
+
+	return sts & 0xffff;
+}
+
+/**
+ * e1000_ce4100_mdio_write - write a register of a PHY on the CE4100 MDIO bus
+ * @hw: Struct containing variables accessed by shared code
+ * @addr: PHY address
+ * @reg: register number
+ * @val: value to write
+ *
+ * Return: 0, or a negative error code.
+ */
+int e1000_ce4100_mdio_write(struct e1000_hw *hw, int addr, int reg, u16 val)
+{
+	if (reg > MAX_PHY_REG_ADDRESS)
+		return -EINVAL;
+
+	return e1000_ce4100_mdio_cmd(hw, FIELD_PREP(E1000_MDIC_DATA_MASK, val) |
+				     FIELD_PREP(E1000_MDIC_REG_MASK, reg) |
+				     FIELD_PREP(E1000_MDIC_PHY_MASK, addr) |
+				     INTEL_CE_GBE_MDIC_OP_WRITE);
+}
+
 /**
  * e1000_read_phy_reg - read a phy register
  * @hw: Struct containing variables accessed by shared code
diff --git a/drivers/net/ethernet/intel/e1000/e1000_hw.h b/drivers/net/ethernet/intel/e1000/e1000_hw.h
index 31a916be4ec0b..74fec65188183 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_hw.h
+++ b/drivers/net/ethernet/intel/e1000/e1000_hw.h
@@ -273,6 +273,8 @@ void e1000_set_media_type(struct e1000_hw *hw);
 s32 e1000_setup_link(struct e1000_hw *hw);
 s32 e1000_setup_forced_link(struct e1000_hw *hw);
 void e1000_set_fc_watermarks(struct e1000_hw *hw);
+int e1000_ce4100_mdio_read(struct e1000_hw *hw, int addr, int reg);
+int e1000_ce4100_mdio_write(struct e1000_hw *hw, int addr, int reg, u16 val);
 s32 e1000_phy_setup_autoneg(struct e1000_hw *hw);
 void e1000_config_collision_dist(struct e1000_hw *hw);
 s32 e1000_check_for_link(struct e1000_hw *hw);
diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
index 7519e56362023..e593a3a7ff7f7 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_main.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
@@ -943,6 +943,80 @@ static int e1000_init_hw_struct(struct e1000_adapter *adapter,
 	return 0;
 }
 
+static int e1000_mdio_read(struct mii_bus *bus, int addr, int reg)
+{
+	return e1000_ce4100_mdio_read(bus->priv, addr, reg);
+}
+
+static int e1000_mdio_write(struct mii_bus *bus, int addr, int reg, u16 val)
+{
+	return e1000_ce4100_mdio_write(bus->priv, addr, reg, val);
+}
+
+/**
+ * e1000_mdio_register - register the CE4100 MDIO bus from the device tree
+ * @adapter: board private structure
+ *
+ * If the device's OF node has an "mdio" child, register the MAC's MDIO
+ * bus with the devices it describes, so that their drivers probe. That
+ * takes phylink, set up first: e1000's own PHY code stays off the bus
+ * then. The bus goes before the MAC's registers are unmapped, so it is not
+ * device-managed.
+ *
+ * Return: 0 if there is no bus to register or it is registered, else an
+ * error.
+ */
+static int e1000_mdio_register(struct e1000_adapter *adapter)
+{
+	struct device *dev = &adapter->pdev->dev;
+	struct device_node *np;
+	struct mii_bus *bus;
+	int err;
+
+	np = of_get_available_child_by_name(dev->of_node, "mdio");
+	if (!np)
+		return 0;
+
+	/* Without phylink, e1000's own PHY code would drive the bus too */
+	if (!adapter->phylink) {
+		e_dev_err("an mdio node needs a phy-handle or a fixed-link\n");
+		err = -EINVAL;
+		goto out;
+	}
+
+	bus = mdiobus_alloc();
+	if (!bus) {
+		err = -ENOMEM;
+		goto out;
+	}
+
+	bus->name = "e1000 CE4100 MDIO";
+	strscpy(bus->id, pci_name(adapter->pdev), MII_BUS_ID_SIZE);
+	bus->priv = &adapter->hw;
+	bus->parent = dev;
+	bus->read = e1000_mdio_read;
+	bus->write = e1000_mdio_write;
+
+	err = of_mdiobus_register(bus, np);
+	if (err)
+		mdiobus_free(bus);
+	else
+		adapter->mii_bus = bus;
+out:
+	of_node_put(np);
+	return err;
+}
+
+static void e1000_mdio_unregister(struct e1000_adapter *adapter)
+{
+	if (!adapter->mii_bus)
+		return;
+
+	mdiobus_unregister(adapter->mii_bus);
+	mdiobus_free(adapter->mii_bus);
+	adapter->mii_bus = NULL;
+}
+
 static struct e1000_adapter *e1000_from_phylink(struct phylink_config *config)
 {
 	return netdev_priv(to_net_dev(config->dev));
@@ -1012,9 +1086,10 @@ static const struct phylink_mac_ops e1000_phylink_mac_ops = {
  * e1000_phylink_init - hand the link of a CE4100 to phylink
  * @adapter: board private structure
  *
- * If the device's OF node has a fixed-link, let phylink manage the link
- * and force the MAC to whatever it resolves. Without one, the MAC
- * manages its PHY itself as before.
+ * If the device's OF node has a fixed-link or a phy-handle, let phylink
+ * manage the link and force the MAC to whatever it resolves. The
+ * phy-handle may point to a PHY on any MDIO bus. Without either property,
+ * the MAC manages its PHY itself as before.
  *
  * Return: 0 if phylink is not used or is set up, else an error.
  */
@@ -1026,7 +1101,8 @@ static int e1000_phylink_init(struct e1000_adapter *adapter)
 	phy_interface_t interface;
 	struct phylink *phylink;
 
-	if (!np || !of_phy_is_fixed_link(np))
+	if (!np || (!of_phy_is_fixed_link(np) &&
+		    !of_property_present(np, "phy-handle")))
 		return 0;
 
 	if (of_get_phy_mode(np, &interface) ||
@@ -1347,11 +1423,18 @@ static int e1000_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	/* initialize the wol settings based on the eeprom settings */
 	adapter->wol = adapter->eeprom_wol;
 	device_set_wakeup_enable(&adapter->pdev->dev, adapter->wol);
+	/* phylib keeps a PHY up across suspend only if told of WoL */
+	netdev->ethtool->wol_enabled = adapter->wol &&
+				       device_can_wakeup(&pdev->dev);
 
 	if (hw->mac_type == e1000_ce4100) {
 		err = e1000_phylink_init(adapter);
 		if (err)
 			goto err_phylink;
+
+		err = e1000_mdio_register(adapter);
+		if (err)
+			goto err_phylink;
 	}
 
 	/* Auto detect PHY address */
@@ -1405,6 +1488,7 @@ static int e1000_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	e1000_phy_hw_reset(hw);
 err_phylink:
 	e1000_phylink_destroy(adapter);
+	e1000_mdio_unregister(adapter);
 
 	if (hw->flash_address)
 		iounmap(hw->flash_address);
@@ -1454,6 +1538,7 @@ static void e1000_remove(struct pci_dev *pdev)
 
 	e1000_phy_hw_reset(hw);
 	e1000_phylink_destroy(adapter);
+	e1000_mdio_unregister(adapter);
 
 	kfree(adapter->tx_ring);
 	kfree(adapter->rx_ring);
@@ -1552,6 +1637,13 @@ int e1000_open(struct net_device *netdev)
 	if (!adapter->phylink)
 		netif_carrier_off(netdev);
 
+	if (adapter->phylink) {
+		err = phylink_of_phy_connect(adapter->phylink,
+					     adapter->pdev->dev.of_node, 0);
+		if (err)
+			return err;
+	}
+
 	/* allocate transmit descriptors */
 	err = e1000_setup_all_tx_resources(adapter);
 	if (err)
@@ -1612,6 +1704,8 @@ int e1000_open(struct net_device *netdev)
 	e1000_free_all_tx_resources(adapter);
 err_setup_tx:
 	e1000_reset(adapter);
+	if (adapter->phylink)
+		phylink_disconnect_phy(adapter->phylink);
 
 	return err;
 }
@@ -1642,8 +1736,10 @@ int e1000_close(struct net_device *netdev)
 	set_bit(__E1000_DOWN, &adapter->flags);
 	clear_bit(__E1000_RESETTING, &adapter->flags);
 
-	if (adapter->phylink)
+	if (adapter->phylink) {
 		phylink_stop(adapter->phylink);
+		phylink_disconnect_phy(adapter->phylink);
+	}
 
 	e1000_down(adapter);
 	e1000_power_down_phy(adapter);
@@ -5420,8 +5516,20 @@ static int e1000_resume(struct device *dev)
 
 	if (netif_running(netdev)) {
 		e1000_up(adapter);
-		if (adapter->phylink)
+		if (adapter->phylink) {
+			struct phy_device *phydev = netdev->phydev;
+
+			/* phylib leaves the PHY's setup to us on resume; the
+			 * lock keeps its IRQ handler and state machine out
+			 */
+			if (phydev) {
+				mutex_lock(&phydev->lock);
+				if (phy_init_hw(phydev))
+					e_dev_warn("PHY setup failed on resume\n");
+				mutex_unlock(&phydev->lock);
+			}
 			phylink_resume(adapter->phylink);
+		}
 	}
 	rtnl_unlock();
 

-- 
Git-155)

