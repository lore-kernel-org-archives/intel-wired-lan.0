Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D1D606A332
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 07:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=6LmLT5OJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5F31B608B8;
	Tue,  1 Dec 2026 07:21:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1yl4dUoNCWsz; Tue,  1 Dec 2026 07:21:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8507C608BB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796109700;
	b=N+erELTsJ9loOJPkwucT/ulrr9IoqY/tXnC8JyDuNM9RZ+xHMazUTRawGpjoWn9b8Q9A
	 LX9LfZROVWy0TbYzJ1TU6Eg26+2ezZX6nCqWNIOmf8i4hDTutaZLx88chwdoT6jwTUlY9
	 hih6ehalL743Y17RgN2WlLU9X+/xScRo2RRFCYU2aiUuAoXb6TpbehnZvVADXQZeMhPhb
	 jmzsPmTTpbjnBOlSnyR6LA+MQwEuGWUL7TfB+YTJRt/6tMKMZ1bnF6aJOuhyfe7gA3q/L
	 LH7BfzUytwKi6T3MXZXeW9T4a34XutX7kre+E6SUt6s1wXeRWdAj8/UPZ2WzhSnZ5cQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796109700;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=78wujSoBIzzNU4GbLi0R0YT0NkM82RVLoOE2Fsbd99o=;
	b=RJCKW29yHRpS1GMe77eCkkIsgiXhqTsUwYRlOJJN8Fqv2nCoFNrVYFIOAE0WV25u4wan
	 2fA8wY6U32NtcTckMiHojDJ5dPK84tjTX5lpDdYVmUGsy9o8szA01zomUo9/v+bk3Jnmh
	 RzcSuAXrw5aSO+CML9VM6rbTxu+40bmIHI5oXfxZ4HG7WXDZZc6vC6lpYpdGriQ6Gga5X
	 vmkXkDLzZKCcaMY56R2GbhvLuh4GOtg/6afL510m8y5TtB9I5qz0twlV7RRrGRXamo2xr
	 xmuHiJSrcGz1H6MXdYjuY01TdDiZzQtNH0aqxra4DP6u2V/nHRxrKwh/cfJ647w12iA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796109700;
	bh=78wujSoBIzzNU4GbLi0R0YT0NkM82RVLoOE2Fsbd99o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=6LmLT5OJQIzG9L5sKzJazDW3lEAMsoOytEgusZ5kuCJ/fjU+1Blp4W2Mf2zjExcYL
	 51Q8THtINbHiJY5SS9sfOu4guK+SXJAO/9aDSHZWE+jHy/cgksBOHtZGdG70EeIcuF
	 brTQZCzQZuXam0QF9tnztD0cH5oU0qUXgtrC6WbeR6gFcNRTJS2o7vwWbUf31fg9ZX
	 psVi5+ceWnPxTmwlltsTM0uKOCdAaF+xV9pesenjnJCIXY20T+ugi+PKBPeXMsuMRy
	 LuLEG9p0pOgXKXEBqal47pdHsPz3W4YJVGeP//LcnF0a7RgX/EPZbKhYY/29j/Uo8t
	 d7KLeluxP40yQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8507C608BB;
	Tue,  1 Dec 2026 07:21:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 622D749E
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 07:21:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 600FB80A87
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 07:21:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nOa-dznvDIoH for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 07:21:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6D6E580A5A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=209.85.128.178
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.128.178;
 helo=mail-yw1-f178.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com
 [209.85.128.178])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6D6E580A5A
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 07:21:36 +0000 (UTC)
Received: by mail-yw1-f178.google.com with SMTP id
 00721157ae682-8b4d6981c67so76818707b3.1
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 23:21:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796109696; x=1796714496;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=78wujSoBIzzNU4GbLi0R0YT0NkM82RVLoOE2Fsbd99o=;
 b=EGfLL6UCLzdK+D7Kog04bfxOWRyTE78dw3WS7Hyf9K3XuLi01ljFS0s2eNr0UsxOew
 gbVMLuUdkms2YgEu5JkfjXUWTbTceTsMUIQzjfgVRK2cxODU9xAEdabPpTztn0Z4pZts
 i8Kon3uHDDOJ97Kz+SithJGegiwmpTt9ERtAvkwL49ZVugcnjmvJOzk765oOS0jgRMZa
 3UjbuKgvoeOZYv1xhvQsaDUVMjoLjUYuwWXW1dxDioTENf+qZoBVLS8dygNPeuYQwO1f
 JZqxvGRrO5SHmQ3NTPHJtFZLdDyliQNbF8QQgmqOIfW/oc0YoYQWQHmG4R2VB7P0/lwq
 2ngg==
X-Gm-Message-State: APuU4Z+QhvCmEZNWUdCinSjlQxtVPVsXyY/r+AERXA3JsGCI/ISrDrTH
 teOFYMWnjIcLG+hiXCR4MY4SbQAe0MsyeXePkXrsbLDIiKcDjjdKsIeC
X-Gm-Gg: AZFdTZfwfwg7dR+H/X9eKZpvUEVyFHbD/zZFEbEGvIN3ckjZiXD6ePsaQoCF/wVwq8w
 L4C3aVFcAhClCBCHtVnjQV1rdWLR4XLL1YHOna8GdFRZk/RVlmBKwoDTJJS/r4eh7aUrlxRLexa
 VC8bzVevSFHeZzyrqBYemAbz5kK46N+JtJ2rusI92VFY6wy0SBOih6YKoRnjYGqhrrxGVqyZBEG
 uAJWas9Hk2nD2+tGLX/fp6/apzZvCMJUDq28RUCMtEdmqZqiiGBl9k7WGOCVdnaXo1bhpu3i6OD
 Y2U8P9ARmrRAGzIL3FAdzB6teX4kIKPoKLzk5JHSIYuCc86hWyVAd2FntRQmd6EAqRY4s8yIWtt
 YfswyPQP54MQLruGNTl70eVz/BmigXQcvSIat7OIjr/A62xVeTPJIpCyMPEPIeujeGmsChWs0fN
 /xWNAEcf5kRt4nb3vuhsUlp1CIS2dJ/ZYiWcax/gc5d6VcDYYkyyxGbTBl5ceZM/dQURz2433Ho
 53c92173XxB3zHzrfKQyh3bs3KKZ8FRVrT526GdY6bLmi/Iej6eyqDtGNZl97jwQrxWXzK3/IxB
 YmTuBMzzfGLW/+DXXZoh73HYs/2o72FxP6Vs0r9ZFkCcjTKPG4kWCLCTwj/sHa+CBbve0fkZ9CD
 cWsP2VK04CuP9KG+8OQ1cx44u8zuTAKURa1dORE4uPq3jhKmfsn31AijSwb/mZKPqhe+1RwA5fH
 XEQAT9R7cdsO/yQ9ecV1VRato=
X-Received: by 2002:a05:690c:a91:b0:8b4:dba5:f12c with SMTP id
 00721157ae682-8b52047fd3fmr154783717b3.28.1796109695854; 
 Mon, 30 Nov 2026 23:21:35 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([71.68.170.161]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b52028c7f5sm141501177b3.12.2026.11.30.23.21.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 23:21:34 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 01 Dec 2026 02:21:19 -0500
Subject: [PATCH iwl-next 3/4] e1000: attach a CE4100 PHY through phylink
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-e1000-phylink-v1-3-21e6f1c816a0@telaak.dev>
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
In-Reply-To: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If the device's OF node has a phy-handle, register the MAC's MDIO bus
from the node's "mdio" child and let phylink connect the PHY when the
interface is opened. The bus is registered only when phylink manages the
link, and e1000's own PHY accesses are refused then, so the bus lock
alone serializes MDIO accesses and they can sleep while they wait. The
bus is unregistered before the MDIO registers are unmapped. The MAC adds
no RGMII delays: phy-mode goes to the PHY as is, and the RTL8211E test
board runs 1G with rgmii-id.

Without a phy-handle, nothing changes.

Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 drivers/net/ethernet/intel/e1000/e1000.h      |   2 +
 drivers/net/ethernet/intel/e1000/e1000_hw.c   |  56 ++++++++++++++
 drivers/net/ethernet/intel/e1000/e1000_hw.h   |   2 +
 drivers/net/ethernet/intel/e1000/e1000_main.c | 101 ++++++++++++++++++++++++--
 4 files changed, 155 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000/e1000.h b/drivers/net/ethernet/intel/e1000/e1000.h
index 0c1986e16d76..348e2ab71f29 100644
--- a/drivers/net/ethernet/intel/e1000/e1000.h
+++ b/drivers/net/ethernet/intel/e1000/e1000.h
@@ -42,6 +42,7 @@
 #include <linux/mii.h>
 #include <linux/ethtool.h>
 #include <linux/if_vlan.h>
+#include <linux/phy.h>
 #include <linux/phylink.h>
 
 #define BAR_0		0
@@ -273,6 +274,7 @@ struct e1000_adapter {
 
 	/* structs defined in e1000_hw.h */
 	struct e1000_hw hw;
+	struct mii_bus *mii_bus;
 	struct phylink *phylink;
 	struct phylink_config phylink_config;
 	/* phylink's link state vs. MAC resets and TX enable */
diff --git a/drivers/net/ethernet/intel/e1000/e1000_hw.c b/drivers/net/ethernet/intel/e1000/e1000_hw.c
index 58e2d23009a7..181e684e4a0e 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_hw.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_hw.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/iopoll.h>
 #include "e1000.h"
 
 static s32 e1000_check_downshift(struct e1000_hw *hw);
@@ -2837,6 +2838,61 @@ static u16 e1000_shift_in_mdi_bits(struct e1000_hw *hw)
 	return data;
 }
 
+/* The CE4100 MDIO bus is only registered while phylink owns the PHY, and
+ * e1000's own PHY accesses are refused then: the bus lock serializes these.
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
+	ret = e1000_ce4100_mdio_cmd(hw, (reg << E1000_MDIC_REG_SHIFT) |
+				    (addr << E1000_MDIC_PHY_SHIFT) |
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
+	return e1000_ce4100_mdio_cmd(hw, val | (reg << E1000_MDIC_REG_SHIFT) |
+				     (addr << E1000_MDIC_PHY_SHIFT) |
+				     INTEL_CE_GBE_MDIC_OP_WRITE);
+}
+
 /**
  * e1000_read_phy_reg - read a phy register
  * @hw: Struct containing variables accessed by shared code
diff --git a/drivers/net/ethernet/intel/e1000/e1000_hw.h b/drivers/net/ethernet/intel/e1000/e1000_hw.h
index c28f811fadb0..acdd12a1320e 100644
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
index 2343252b89fa..60ccfce3c889 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_main.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
@@ -933,6 +933,72 @@ static int e1000_init_hw_struct(struct e1000_adapter *adapter,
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
+ * Register the MAC's MDIO bus with the PHYs its "mdio" child node
+ * describes, so that their drivers probe. The bus goes before the MAC's
+ * registers are unmapped, so it is not device-managed.
+ *
+ * Return: 0 on success, else an error.
+ */
+static int e1000_mdio_register(struct e1000_adapter *adapter)
+{
+	struct device *dev = &adapter->pdev->dev;
+	struct device_node *np;
+	struct mii_bus *bus;
+	int err;
+
+	np = of_get_child_by_name(dev->of_node, "mdio");
+	if (!np) {
+		e_dev_err("phy-handle needs an mdio node\n");
+		return -EINVAL;
+	}
+
+	bus = mdiobus_alloc();
+	if (!bus) {
+		err = -ENOMEM;
+		goto out;
+	}
+
+	bus->name = "e1000 CE4100 MDIO";
+	snprintf(bus->id, MII_BUS_ID_SIZE, "%s", pci_name(adapter->pdev));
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
@@ -1002,9 +1068,10 @@ static const struct phylink_mac_ops e1000_phylink_mac_ops = {
  * e1000_phylink_init - hand the link of a CE4100 to phylink
  * @adapter: board private structure
  *
- * If the device's OF node has a fixed-link, let phylink manage the link
- * and force the MAC to whatever it resolves. Without one, the MAC
- * manages its PHY itself as before.
+ * If the device's OF node has a fixed-link or a phy-handle, let phylink
+ * manage the link and force the MAC to whatever it resolves. A PHY is
+ * found on the MAC's own MDIO bus, which is registered for it. Without
+ * either property, the MAC manages its PHY itself as before.
  *
  * Return: 0 if phylink is not used or is set up, else an error.
  */
@@ -1015,8 +1082,10 @@ static int e1000_phylink_init(struct e1000_adapter *adapter)
 	struct e1000_hw *hw = &adapter->hw;
 	phy_interface_t interface;
 	struct phylink *phylink;
+	int err;
 
-	if (!np || !of_phy_is_fixed_link(np))
+	if (!np || (!of_phy_is_fixed_link(np) &&
+		    !of_property_present(np, "phy-handle")))
 		return 0;
 
 	if (of_get_phy_mode(np, &interface) ||
@@ -1032,10 +1101,18 @@ static int e1000_phylink_init(struct e1000_adapter *adapter)
 				   MAC_100 | MAC_1000FD;
 	phy_interface_set_rgmii(config->supported_interfaces);
 
+	if (of_property_present(np, "phy-handle")) {
+		err = e1000_mdio_register(adapter);
+		if (err)
+			return err;
+	}
+
 	phylink = phylink_create(config, of_fwnode_handle(np), interface,
 				 &e1000_phylink_mac_ops);
-	if (IS_ERR(phylink))
+	if (IS_ERR(phylink)) {
+		e1000_mdio_unregister(adapter);
 		return PTR_ERR(phylink);
+	}
 
 	adapter->phylink = phylink;
 	hw->phylink = true;
@@ -1056,6 +1133,7 @@ static void e1000_phylink_destroy(struct e1000_adapter *adapter)
 
 	phylink_destroy(adapter->phylink);
 	adapter->phylink = NULL;
+	e1000_mdio_unregister(adapter);
 }
 
 /**
@@ -1539,6 +1617,13 @@ int e1000_open(struct net_device *netdev)
 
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
@@ -1595,6 +1680,8 @@ int e1000_open(struct net_device *netdev)
 	e1000_free_all_tx_resources(adapter);
 err_setup_tx:
 	e1000_reset(adapter);
+	if (adapter->phylink)
+		phylink_disconnect_phy(adapter->phylink);
 
 	return err;
 }
@@ -1625,8 +1712,10 @@ int e1000_close(struct net_device *netdev)
 	set_bit(__E1000_DOWN, &adapter->flags);
 	clear_bit(__E1000_RESETTING, &adapter->flags);
 
-	if (adapter->phylink)
+	if (adapter->phylink) {
 		phylink_stop(adapter->phylink);
+		phylink_disconnect_phy(adapter->phylink);
+	}
 
 	e1000_down(adapter);
 	e1000_power_down_phy(adapter);

-- 
Git-155)

