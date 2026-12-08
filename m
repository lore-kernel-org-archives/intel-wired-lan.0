Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26EAA606A697
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 00:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=xs8Jhmuy
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 06F706060E;
	Tue,  8 Dec 2026 00:23:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id etTvr7j1Ka6f; Tue,  8 Dec 2026 00:23:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 487B8607A0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796689417;
	b=bAAVV1xvwU4NjRJoiUhPFfbiLvSAtIp2JtsG8HlYblwAtWuV2DSq+DKkRAIQehHQuMQu
	 6LRO8OsQLuPYjNzOVgZ00mY/B4Gj0WjYQimBziDb8KuAOrq5AnJZiYtZi0wgxMFCZBCRi
	 7lvsy6aFNhiuKauvwZkKO8bSk/fSn28tkyG187zebKJaGuYNUYQNIqAojw8d+PwVcGRHx
	 MLRjnY+v1IHH51djXxTEm91PUBvwWMPRbMehPCU3twmm8VRnai3SjtcXhBpT+mU2DxMBR
	 hOFDUqr6yegpTYHEBCCVlR9Sf268C5QN9v2Y04DcAXOp1O21OD6SSnsoP2pfljwyArw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796689417;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=eF8CN69ShiPDW99CPiSrw6pdaovbZx1QNTBFFodkD3Q=;
	b=OJLGSt7SYKNQq9G5PSrJT3Q9euXG+XRX7Ef5jXOAUZQbwMAe6kJ7vCQglODY0KM3kx7C
	 28JvT+YQ8b7xkzSjry8yj9iGkxubHKGUsQ134cDFbxwUSwDtsNO+eb+9rOt/EWNLBC9U1
	 kTh66ORLjKMNgiaOmNSejPkA+z60jBBLYYtFOuYKe0UthEfaij6cURmMR9/B1L+YEyZoW
	 Wv44qa28eUZoXshHE9fzDa8bzjlgBpX7AjLGq0jm9rhfb7RxDMi9DgGmV1KrZxYMuExLC
	 oUpBZtWqRsuNAyTq2Hx4omjK1mfgPrmur8MIXyLiaIEVvBFAHgA3DGAldGBwJlJvLSw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796689417;
	bh=eF8CN69ShiPDW99CPiSrw6pdaovbZx1QNTBFFodkD3Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xs8JhmuyeRyHYtmbYAH5km9W/iU4hhF8hUn0rUGZ9OYPOlA4OXCq2/1JnJl6tAqUA
	 7bnPC6QWn6j+b9Y50t843MrvqKZjiHPTX34wB1xyNZtY44CnrrpLKsed9fcOB9SB5e
	 kPViwqIZ+AcOyfwjGYMgiJDrpuIfJtFoI9ucQO3YGy2rtUO4DhhcXkIrlNdqJebORO
	 fJoO8fpuROH+BzHaWTVycyInCJBHCiJxzhhJVUHdLdrtlA2AZUIWYgUiwYkcY/1VmN
	 VqunX9l4vlRT/DLKZevE/ef6zJPRKQBO6ci+dk+3SjKwr2FnOHDr+8Jm7WAMLRChdO
	 vO5IQjYuKoNvw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 487B8607A0;
	Tue,  8 Dec 2026 00:23:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 15C8249E
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 00:23:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EFBF3401A3
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 00:23:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yTRf6lVpwsvx for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 00:23:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2F643400AE
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=209.85.222.169
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.222.169;
 helo=mail-qk1-f169.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com
 [209.85.222.169])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2F643400AE
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 00:23:33 +0000 (UTC)
Received: by mail-qk1-f169.google.com with SMTP id
 af79cd13be357-9495f083657so28515285a.0
 for <intel-wired-lan@lists.osuosl.org>; Mon, 07 Dec 2026 16:23:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796689412; x=1797294212;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eF8CN69ShiPDW99CPiSrw6pdaovbZx1QNTBFFodkD3Q=;
 b=ZKvX/0lrCLY6YPgRbcjgcnQ2vuOPEwhS4s5VRc3pC2RnAi/Qv6XZ7Y4zAxBrJKOfvC
 s9fsu2CeVBloNcOQZW87Y8QVa55QnyzSqL0xU19cDbwPbkcaExXWLQRgxvQgl9MuIqWp
 8UQGaZ8dd/zVH555vcau2mpgYXHz937AzQRsDe8fuQ1YEcgaPibfVBylEuUoIFJkiO1B
 TIQOhS14PUnIiNEtCBvtKp7otYR9QFi/eV6p7hwULjiFoj2AIAhe47vIRK6/GQLFkmQA
 VquLsieVKpqgj0pwepK9WihEF8zo1p8ISvsaLALlj/bSCSFUbgVmxa6K22wKkhTWsO+e
 8fXQ==
X-Gm-Message-State: APuU4Z+MMLjeeMPYpvvs5On0f9PpMzkEfgraQ4g6BXvJI8e6d6kRzfnc
 VAmEsUNO5CxKx2Lvvn1Oec2efwXm53mv2kfdu/G/2n6EXmmOqWiTp2Yc
X-Gm-Gg: AZFdTZeJxg5rlq2OaF4BiUMVA1o7KLbi1XLtA9kpEMZQSYM6lTcOzp+4Evpe1XbeP2s
 pvHogiFzz6LQ94joLVdlpOABCq4aGO0h7OWEDZRym6kyIseo4r8BZBf7tLvpEUk178GaJAs7lJY
 RMs5CIbAkWREMpL1tz4q8uEsvmUxj5F1LVTs+wENrQDpq1/25UXkKMpo9xoDCdmtCBMi9ZP07W+
 TjN7es10HeGy74h468s5jK8L9mEu4MHm6x22URl+1nTcA2PwAkzNVF0AOXUrCuqy5O4KiML8h05
 xIuoli4AKH5YqE+cwdtUCqsOzzMI1rm62I3VIt9aZQCO69y8Kr4W//q53UdOjR0dODktj/86I0z
 vuHZBEjZHFziNInx5nrAggQ5xBSo0ik/NV8nuHeAxsMx3i8ROOiQrjEUxFCO/Q9KtM7Sj+Ptsi9
 0FK4c2erRq/4CEsiXyD0Eytn8ABAxEVwO+Is3bva2TqFvwLpqh5rf5Msi4rdBuG+aeVLHCY8h99
 9lJ/gEOXWySzvGPThtcpHEEaY8FFucnijzgKJFDRYT4paC5OVVk50mCP6662uzwD9kYA3SYUgKM
 g/K1Qv0z7IzQpAJ1wjacPWtL2vofZ3BGk81ZhLJeudTHfzjDm7M/TwHov+mWGZDkn6z4AdkIBlL
 xFgI9yo4TS5aHHy0d+QsEi0S9sXLt4fU5S4HlG2ZY9lT9BqtVJR1MereGi1l5CipIbWA7L1n8D6
 Yu6yvfJtSSexLnLcXwp0FU2thUx3RLVb/MkigumzrcBdE6
X-Received: by 2002:a05:620a:31a7:b0:949:752d:31e6 with SMTP id
 af79cd13be357-94a82f1b16emr1875980785a.79.1796689412458; 
 Mon, 07 Dec 2026 16:23:32 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([71.68.170.161]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f4b93efsm1046287685a.20.2026.12.07.16.23.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 16:23:32 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Mon, 07 Dec 2026 19:23:21 -0500
Subject: [PATCH iwl-next v3 2/4] e1000: use phylink for a CE4100 fixed link
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-e1000-phylink-v3-2-c9976c2047b7@telaak.dev>
References: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
In-Reply-To: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CE4100 GbE MAC can be wired straight to a switch port over RGMII.
It then has no PHY on its MDIO bus: the PHY scan finds nothing and probe
fails.

If the device's OF node has a fixed-link, create a phylink instance from
the node and let it own the link. The MAC is forced to the speed, duplex
and pause phylink resolves, with transmit enabled on link up and
disabled on link down; a mutex orders this against MAC resets and the
driver's VLAN and transmit setup. Link state, ethtool link and pause
settings, autonegotiation restart and the MII ioctls go to phylink,
which is started and stopped with the interface, across suspend and in
PCI error recovery. e1000's own PHY accesses are refused. Only rgmii phy
modes are accepted: the MAC's RMII mode, which e1000 uses for an
RTL8201N, stays with e1000's own PHY code.

Suspend, resume and PCI error resume now take rtnl_lock() before they
check netif_running(), so the interface can't be closed between that
check and the phylink call. phylink is stopped on suspend even with
Wake-on-LAN enabled: its link down only disables transmit, so the MAC
still receives for its wake filters.

Probe drops the carrier before registering the netdev rather than
after, where it could override a carrier phylink already raised.

A failed PHY scan now returns -EIO itself, as phylink setup leaves err
cleared. Without a fixed-link, the link is handled as before; E1000 now
selects PHYLINK.

Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 drivers/net/ethernet/intel/Kconfig               |   1 +
 drivers/net/ethernet/intel/e1000/e1000.h         |  16 ++
 drivers/net/ethernet/intel/e1000/e1000_ethtool.c |  36 ++++
 drivers/net/ethernet/intel/e1000/e1000_hw.c      |  79 ++++++-
 drivers/net/ethernet/intel/e1000/e1000_hw.h      |   4 +
 drivers/net/ethernet/intel/e1000/e1000_main.c    | 256 +++++++++++++++++++++--
 6 files changed, 372 insertions(+), 20 deletions(-)

diff --git a/drivers/net/ethernet/intel/Kconfig b/drivers/net/ethernet/intel/Kconfig
index bd0dd8c28352..afc11b93bbd6 100644
--- a/drivers/net/ethernet/intel/Kconfig
+++ b/drivers/net/ethernet/intel/Kconfig
@@ -45,6 +45,7 @@ config E100
 config E1000
 	tristate "Intel(R) PRO/1000 Gigabit Ethernet support"
 	depends on PCI && HAS_IOPORT
+	select PHYLINK
 	help
 	  This driver supports Intel(R) PRO/1000 gigabit ethernet family of
 	  adapters.  For more information on how to identify your adapter, go
diff --git a/drivers/net/ethernet/intel/e1000/e1000.h b/drivers/net/ethernet/intel/e1000/e1000.h
index ea6ccf4b728b..d01944eda1a1 100644
--- a/drivers/net/ethernet/intel/e1000/e1000.h
+++ b/drivers/net/ethernet/intel/e1000/e1000.h
@@ -42,6 +42,7 @@
 #include <linux/mii.h>
 #include <linux/ethtool.h>
 #include <linux/if_vlan.h>
+#include <linux/phylink.h>
 
 #define BAR_0		0
 #define BAR_1		1
@@ -272,6 +273,13 @@ struct e1000_adapter {
 
 	/* structs defined in e1000_hw.h */
 	struct e1000_hw hw;
+	struct phylink *phylink;
+	struct phylink_config phylink_config;
+	/* phylink's link state vs. MAC resets and TX enable */
+	struct mutex phylink_lock;
+	bool phylink_up;
+	/* set by up/open, cleared by e1000_down(): link-up may enable TX */
+	bool phylink_tx;
 	struct e1000_hw_stats stats;
 	struct e1000_phy_info phy_info;
 	struct e1000_phy_stats phy_stats;
@@ -301,6 +309,14 @@ struct e1000_adapter {
 	struct delayed_work phy_info_task;
 };
 
+/* phylink manages the link, so e1000's own PHY code stays off the PHY */
+static inline bool e1000_uses_phylink(struct e1000_hw *hw)
+{
+	struct e1000_adapter *adapter = hw->back;
+
+	return adapter->phylink;
+}
+
 enum e1000_state_t {
 	__E1000_TESTING,
 	__E1000_RESETTING,
diff --git a/drivers/net/ethernet/intel/e1000/e1000_ethtool.c b/drivers/net/ethernet/intel/e1000/e1000_ethtool.c
index 925f10206cdd..e1728717e7fe 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_ethtool.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_ethtool.c
@@ -90,6 +90,9 @@ static int e1000_get_link_ksettings(struct net_device *netdev,
 	struct e1000_hw *hw = &adapter->hw;
 	u32 supported, advertising;
 
+	if (adapter->phylink)
+		return phylink_ethtool_ksettings_get(adapter->phylink, cmd);
+
 	if (hw->media_type == e1000_media_type_copper) {
 		supported = (SUPPORTED_10baseT_Half |
 			     SUPPORTED_10baseT_Full |
@@ -168,6 +171,9 @@ static int e1000_set_link_ksettings(struct net_device *netdev,
 	struct e1000_hw *hw = &adapter->hw;
 	u32 advertising;
 
+	if (adapter->phylink)
+		return phylink_ethtool_ksettings_set(adapter->phylink, cmd);
+
 	ethtool_convert_link_mode_to_legacy_u32(&advertising,
 						cmd->link_modes.advertising);
 
@@ -250,6 +256,11 @@ static void e1000_get_pauseparam(struct net_device *netdev,
 	struct e1000_adapter *adapter = netdev_priv(netdev);
 	struct e1000_hw *hw = &adapter->hw;
 
+	if (adapter->phylink) {
+		phylink_ethtool_get_pauseparam(adapter->phylink, pause);
+		return;
+	}
+
 	pause->autoneg =
 		(adapter->fc_autoneg ? AUTONEG_ENABLE : AUTONEG_DISABLE);
 
@@ -270,6 +281,9 @@ static int e1000_set_pauseparam(struct net_device *netdev,
 	struct e1000_hw *hw = &adapter->hw;
 	int retval = 0;
 
+	if (adapter->phylink)
+		return phylink_ethtool_set_pauseparam(adapter->phylink, pause);
+
 	adapter->fc_autoneg = pause->autoneg;
 
 	while (test_and_set_bit(__E1000_RESETTING, &adapter->flags))
@@ -349,6 +363,9 @@ static void e1000_get_regs(struct net_device *netdev, struct ethtool_regs *regs,
 	regs_buff[11] = er32(TIDV);
 
 	regs_buff[12] = hw->phy_type;  /* PHY type (IGP=1, M88=0) */
+	if (adapter->phylink)	/* no PHY of the MAC's: leave its words zero */
+		goto no_phy;
+
 	if (hw->phy_type == e1000_phy_igp) {
 		e1000_write_phy_reg(hw, IGP01E1000_PHY_PAGE_SELECT,
 				    IGP01E1000_PHY_AGC_A);
@@ -403,6 +420,7 @@ static void e1000_get_regs(struct net_device *netdev, struct ethtool_regs *regs,
 	e1000_read_phy_reg(hw, PHY_1000T_STATUS, &phy_data);
 	regs_buff[24] = (u32)phy_data;  /* phy local receiver status */
 	regs_buff[25] = regs_buff[24];  /* phy remote receiver status */
+no_phy:
 	if (hw->mac_type >= e1000_82540 &&
 	    hw->media_type == e1000_media_type_copper) {
 		regs_buff[26] = er32(MANC);
@@ -1452,6 +1470,14 @@ static int e1000_run_loopback_test(struct e1000_adapter *adapter)
 
 static int e1000_loopback_test(struct e1000_adapter *adapter, u64 *data)
 {
+	/* Under phylink the MAC has no PHY of its own to loop back
+	 * through, so the test is skipped and reports a pass.
+	 */
+	if (adapter->phylink) {
+		*data = 0;
+		return 0;
+	}
+
 	*data = e1000_setup_desc_rings(adapter);
 	if (*data)
 		goto out;
@@ -1470,6 +1496,13 @@ static int e1000_loopback_test(struct e1000_adapter *adapter, u64 *data)
 static int e1000_link_test(struct e1000_adapter *adapter, u64 *data)
 {
 	struct e1000_hw *hw = &adapter->hw;
+
+	/* Under phylink the MAC's link is forced; ask phylink */
+	if (adapter->phylink) {
+		*data = !READ_ONCE(adapter->phylink_up);
+		return *data;
+	}
+
 	*data = 0;
 	if (hw->media_type == e1000_media_type_internal_serdes) {
 		int i = 0;
@@ -1802,6 +1835,9 @@ static int e1000_nway_reset(struct net_device *netdev)
 {
 	struct e1000_adapter *adapter = netdev_priv(netdev);
 
+	if (adapter->phylink)
+		return phylink_ethtool_nway_reset(adapter->phylink);
+
 	if (netif_running(netdev))
 		e1000_reinit_locked(adapter);
 	return 0;
diff --git a/drivers/net/ethernet/intel/e1000/e1000_hw.c b/drivers/net/ethernet/intel/e1000/e1000_hw.c
index 0e5de52b1067..f367b87938f1 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_hw.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_hw.c
@@ -747,8 +747,12 @@ s32 e1000_setup_link(struct e1000_hw *hw)
 	}
 
 	/* Call the necessary subroutine to configure the link. */
-	ret_val = (hw->media_type == e1000_media_type_copper) ?
-	    e1000_setup_copper_link(hw) : e1000_setup_fiber_serdes_link(hw);
+	if (e1000_uses_phylink(hw))
+		ret_val = e1000_setup_forced_link(hw);
+	else if (hw->media_type == e1000_media_type_copper)
+		ret_val = e1000_setup_copper_link(hw);
+	else
+		ret_val = e1000_setup_fiber_serdes_link(hw);
 
 	/* Initialize the flow control address, type, and PAUSE timer
 	 * registers to their default values.  This is done even if flow
@@ -763,6 +767,17 @@ s32 e1000_setup_link(struct e1000_hw *hw)
 
 	ew32(FCTTV, hw->fc_pause_time);
 
+	e1000_set_fc_watermarks(hw);
+
+	return ret_val;
+}
+
+/**
+ * e1000_set_fc_watermarks - set the flow control receive thresholds
+ * @hw: Struct containing variables accessed by shared code
+ */
+void e1000_set_fc_watermarks(struct e1000_hw *hw)
+{
 	/* Set the flow control receive threshold registers.  Normally,
 	 * these registers will be set to a default threshold that may be
 	 * adjusted later by the driver's runtime code.  However, if the
@@ -785,7 +800,6 @@ s32 e1000_setup_link(struct e1000_hw *hw)
 			ew32(FCRTH, hw->fc_high_water);
 		}
 	}
-	return ret_val;
 }
 
 /**
@@ -1407,6 +1421,50 @@ static s32 e1000_copper_link_postconfig(struct e1000_hw *hw)
 	return E1000_SUCCESS;
 }
 
+/**
+ * e1000_setup_forced_link - force the MAC to the link phylink resolved
+ * @hw: Struct containing variables accessed by shared code
+ *
+ * phylink owns the link, so set speed, duplex and link up in the MAC from
+ * what it last reported rather than from autonegotiation.
+ *
+ * Return: E1000_SUCCESS, or the error from setting flow control.
+ */
+s32 e1000_setup_forced_link(struct e1000_hw *hw)
+{
+	u32 ctrl, ctrl_aux;
+
+	ctrl_aux = er32(CTL_AUX);
+	ctrl_aux &= ~E1000_CTL_AUX_RMII;
+	ew32(CTL_AUX, ctrl_aux);
+
+	ctrl = er32(CTRL);
+	ctrl &= ~(E1000_CTRL_ASDE | E1000_CTRL_SPD_SEL | E1000_CTRL_FD);
+	ctrl |= E1000_CTRL_SLU | E1000_CTRL_FRCSPD | E1000_CTRL_FRCDPX;
+
+	switch (hw->forced_speed) {
+	case SPEED_1000:
+		ctrl |= E1000_CTRL_SPD_1000;
+		break;
+	case SPEED_100:
+		ctrl |= E1000_CTRL_SPD_100;
+		break;
+	default:
+		ctrl |= E1000_CTRL_SPD_10;
+		break;
+	}
+
+	if (hw->forced_full_duplex)
+		ctrl |= E1000_CTRL_FD;
+
+	ew32(CTRL, ctrl);
+	E1000_WRITE_FLUSH();
+
+	e1000_config_collision_dist(hw);
+
+	return e1000_force_mac_fc(hw);
+}
+
 /**
  * e1000_setup_copper_link - phy/speed/duplex setting
  * @hw: Struct containing variables accessed by shared code
@@ -2375,6 +2433,12 @@ s32 e1000_check_for_link(struct e1000_hw *hw)
 	s32 ret_val;
 	u16 phy_data;
 
+	/* phylink tracks the link, with no PHY access from here */
+	if (e1000_uses_phylink(hw)) {
+		hw->get_link_status = false;
+		return E1000_SUCCESS;
+	}
+
 	er32(CTRL);
 	status = er32(STATUS);
 
@@ -2787,6 +2851,9 @@ s32 e1000_read_phy_reg(struct e1000_hw *hw, u32 reg_addr, u16 *phy_data)
 	u32 ret_val;
 	unsigned long flags;
 
+	if (e1000_uses_phylink(hw))
+		return -E1000_ERR_PHY;
+
 	spin_lock_irqsave(&e1000_phy_lock, flags);
 
 	if ((hw->phy_type == e1000_phy_igp) &&
@@ -2924,6 +2991,9 @@ s32 e1000_write_phy_reg(struct e1000_hw *hw, u32 reg_addr, u16 phy_data)
 	u32 ret_val;
 	unsigned long flags;
 
+	if (e1000_uses_phylink(hw))
+		return -E1000_ERR_PHY;
+
 	spin_lock_irqsave(&e1000_phy_lock, flags);
 
 	if ((hw->phy_type == e1000_phy_igp) &&
@@ -3041,6 +3111,9 @@ s32 e1000_phy_hw_reset(struct e1000_hw *hw)
 	u32 ctrl, ctrl_ext;
 	u32 led_ctrl;
 
+	if (e1000_uses_phylink(hw))
+		return E1000_SUCCESS;
+
 	e_dbg("Resetting Phy...\n");
 
 	if (hw->mac_type > e1000_82543) {
diff --git a/drivers/net/ethernet/intel/e1000/e1000_hw.h b/drivers/net/ethernet/intel/e1000/e1000_hw.h
index 95cdd17134e5..31a916be4ec0 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_hw.h
+++ b/drivers/net/ethernet/intel/e1000/e1000_hw.h
@@ -271,6 +271,8 @@ void e1000_set_media_type(struct e1000_hw *hw);
 
 /* Link Configuration */
 s32 e1000_setup_link(struct e1000_hw *hw);
+s32 e1000_setup_forced_link(struct e1000_hw *hw);
+void e1000_set_fc_watermarks(struct e1000_hw *hw);
 s32 e1000_phy_setup_autoneg(struct e1000_hw *hw);
 void e1000_config_collision_dist(struct e1000_hw *hw);
 s32 e1000_check_for_link(struct e1000_hw *hw);
@@ -1388,6 +1390,8 @@ struct e1000_hw {
 	e1000_dsp_config dsp_config_state;
 	bool get_link_status;
 	bool serdes_has_link;
+	bool forced_full_duplex;
+	u16 forced_speed;
 	bool tbi_compatibility_en;
 	bool tbi_compatibility_on;
 	bool laa_is_present;
diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
index a52fff0259a1..fed2c0738a93 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_main.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
@@ -7,6 +7,8 @@
 #include <linux/prefetch.h>
 #include <linux/bitops.h>
 #include <linux/if_vlan.h>
+#include <linux/of_mdio.h>
+#include <linux/of_net.h>
 
 char e1000_driver_name[] = "e1000";
 static char e1000_driver_string[] = "Intel(R) PRO/1000 Network Driver";
@@ -357,6 +359,7 @@ static void e1000_release_manageability(struct e1000_adapter *adapter)
 static void e1000_configure(struct e1000_adapter *adapter)
 {
 	struct net_device *netdev = adapter->netdev;
+	bool phylink = adapter->phylink;
 	int i;
 
 	e1000_set_rx_mode(netdev);
@@ -364,7 +367,12 @@ static void e1000_configure(struct e1000_adapter *adapter)
 	e1000_restore_vlan(adapter);
 	e1000_init_manageability(adapter);
 
+	/* phylink's link-up rewrites TCTL too */
+	if (phylink)
+		mutex_lock(&adapter->phylink_lock);
 	e1000_configure_tx(adapter);
+	if (phylink)
+		mutex_unlock(&adapter->phylink_lock);
 	e1000_setup_rctl(adapter);
 	e1000_configure_rx(adapter);
 	/* call E1000_DESC_UNUSED which always leaves
@@ -393,6 +401,15 @@ int e1000_up(struct e1000_adapter *adapter)
 
 	netif_wake_queue(adapter->netdev);
 
+	/* phylink does not report a link it still has after a reset */
+	if (adapter->phylink) {
+		mutex_lock(&adapter->phylink_lock);
+		adapter->phylink_tx = true;
+		if (adapter->phylink_up)
+			ew32(TCTL, er32(TCTL) | E1000_TCTL_EN);
+		mutex_unlock(&adapter->phylink_lock);
+	}
+
 	/* fire a link change interrupt to start the watchdog */
 	ew32(ICS, E1000_ICS_LSC);
 	return 0;
@@ -482,6 +499,7 @@ void e1000_down(struct e1000_adapter *adapter)
 {
 	struct e1000_hw *hw = &adapter->hw;
 	struct net_device *netdev = adapter->netdev;
+	bool phylink = adapter->phylink;
 	u32 rctl, tctl;
 
 	/* disable receives in the hardware */
@@ -491,10 +509,17 @@ void e1000_down(struct e1000_adapter *adapter)
 
 	netif_tx_disable(netdev);
 
-	/* disable transmits in the hardware */
+	/* disable transmits in the hardware, and keep phylink's link-up
+	 * from enabling them again
+	 */
+	if (phylink)
+		mutex_lock(&adapter->phylink_lock);
+	adapter->phylink_tx = false;
 	tctl = er32(TCTL);
 	tctl &= ~E1000_TCTL_EN;
 	ew32(TCTL, tctl);
+	if (phylink)
+		mutex_unlock(&adapter->phylink_lock);
 	/* flush both disables and wait for them to finish */
 	E1000_WRITE_FLUSH();
 	msleep(10);
@@ -505,8 +530,10 @@ void e1000_down(struct e1000_adapter *adapter)
 	 * bit to decide whether it should enable transmits again). Such
 	 * a race condition would result into transmission being disabled
 	 * in the hardware until the next IFF_DOWN+IFF_UP cycle.
+	 * With phylink, the carrier is phylink's.
 	 */
-	netif_carrier_off(netdev);
+	if (!adapter->phylink)
+		netif_carrier_off(netdev);
 
 	netif_queue_set_napi(netdev, 0, NETDEV_QUEUE_TYPE_RX, NULL);
 	netif_queue_set_napi(netdev, 0, NETDEV_QUEUE_TYPE_TX, NULL);
@@ -520,8 +547,11 @@ void e1000_down(struct e1000_adapter *adapter)
 	 */
 	e1000_down_and_stop(adapter);
 
-	adapter->link_speed = 0;
-	adapter->link_duplex = 0;
+	/* phylink reports no new link after the reset: keep this one */
+	if (!adapter->phylink) {
+		adapter->link_speed = 0;
+		adapter->link_duplex = 0;
+	}
 
 	e1000_reset(adapter);
 	e1000_clean_all_tx_rings(adapter);
@@ -542,7 +572,7 @@ void e1000_reinit_locked(struct e1000_adapter *adapter)
 	clear_bit(__E1000_RESETTING, &adapter->flags);
 }
 
-void e1000_reset(struct e1000_adapter *adapter)
+static void __e1000_reset(struct e1000_adapter *adapter)
 {
 	struct e1000_hw *hw = &adapter->hw;
 	u32 pba = 0, tx_space, min_tx_space, min_rx_space;
@@ -697,6 +727,18 @@ void e1000_reset(struct e1000_adapter *adapter)
 	e1000_release_manageability(adapter);
 }
 
+void e1000_reset(struct e1000_adapter *adapter)
+{
+	if (!adapter->phylink) {
+		__e1000_reset(adapter);
+		return;
+	}
+
+	mutex_lock(&adapter->phylink_lock);
+	__e1000_reset(adapter);
+	mutex_unlock(&adapter->phylink_lock);
+}
+
 /* Dump the eeprom for users having checksum issues */
 static void e1000_dump_eeprom(struct e1000_adapter *adapter)
 {
@@ -901,6 +943,130 @@ static int e1000_init_hw_struct(struct e1000_adapter *adapter,
 	return 0;
 }
 
+static struct e1000_adapter *e1000_from_phylink(struct phylink_config *config)
+{
+	return netdev_priv(to_net_dev(config->dev));
+}
+
+static void e1000_mac_config(struct phylink_config *config, unsigned int mode,
+			     const struct phylink_link_state *state)
+{
+}
+
+static void e1000_mac_link_down(struct phylink_config *config,
+				unsigned int mode, phy_interface_t interface)
+{
+	struct e1000_adapter *adapter = e1000_from_phylink(config);
+	struct e1000_hw *hw = &adapter->hw;
+
+	mutex_lock(&adapter->phylink_lock);
+	WRITE_ONCE(adapter->phylink_up, false);
+	adapter->link_speed = 0;
+	adapter->link_duplex = 0;
+	ew32(TCTL, er32(TCTL) & ~E1000_TCTL_EN);
+	mutex_unlock(&adapter->phylink_lock);
+}
+
+static void e1000_mac_link_up(struct phylink_config *config,
+			      struct phy_device *phy, unsigned int mode,
+			      phy_interface_t interface, int speed, int duplex,
+			      bool tx_pause, bool rx_pause)
+{
+	struct e1000_adapter *adapter = e1000_from_phylink(config);
+	struct e1000_hw *hw = &adapter->hw;
+
+	mutex_lock(&adapter->phylink_lock);
+	hw->forced_speed = speed;
+	hw->forced_full_duplex = duplex == DUPLEX_FULL;
+	if (tx_pause && rx_pause)
+		hw->fc = E1000_FC_FULL;
+	else if (tx_pause)
+		hw->fc = E1000_FC_TX_PAUSE;
+	else if (rx_pause)
+		hw->fc = E1000_FC_RX_PAUSE;
+	else
+		hw->fc = E1000_FC_NONE;
+	hw->original_fc = hw->fc;
+
+	e1000_setup_forced_link(hw);
+	e1000_set_fc_watermarks(hw);
+
+	adapter->link_speed = speed;
+	adapter->link_duplex = duplex == DUPLEX_FULL ? FULL_DUPLEX :
+						       HALF_DUPLEX;
+	adapter->tx_timeout_factor = speed == SPEED_10 ? 16 : 1;
+	WRITE_ONCE(adapter->phylink_up, true);
+
+	if (adapter->phylink_tx)
+		ew32(TCTL, er32(TCTL) | E1000_TCTL_EN);
+	mutex_unlock(&adapter->phylink_lock);
+}
+
+static const struct phylink_mac_ops e1000_phylink_mac_ops = {
+	.mac_config = e1000_mac_config,
+	.mac_link_down = e1000_mac_link_down,
+	.mac_link_up = e1000_mac_link_up,
+};
+
+/**
+ * e1000_phylink_init - hand the link of a CE4100 to phylink
+ * @adapter: board private structure
+ *
+ * If the device's OF node has a fixed-link, let phylink manage the link
+ * and force the MAC to whatever it resolves. Without one, the MAC
+ * manages its PHY itself as before.
+ *
+ * Return: 0 if phylink is not used or is set up, else an error.
+ */
+static int e1000_phylink_init(struct e1000_adapter *adapter)
+{
+	struct device_node *np = adapter->pdev->dev.of_node;
+	struct phylink_config *config = &adapter->phylink_config;
+	struct e1000_hw *hw = &adapter->hw;
+	phy_interface_t interface;
+	struct phylink *phylink;
+
+	if (!np || !of_phy_is_fixed_link(np))
+		return 0;
+
+	if (of_get_phy_mode(np, &interface) ||
+	    !phy_interface_mode_is_rgmii(interface)) {
+		e_dev_err("phy-mode must be an rgmii mode\n");
+		return -EINVAL;
+	}
+
+	config->dev = &adapter->netdev->dev;
+	config->type = PHYLINK_NETDEV;
+	config->mac_managed_pm = true;
+	config->mac_capabilities = MAC_SYM_PAUSE | MAC_ASYM_PAUSE | MAC_10 |
+				   MAC_100 | MAC_1000FD;
+	phy_interface_set_rgmii(config->supported_interfaces);
+
+	phylink = phylink_create(config, of_fwnode_handle(np), interface,
+				 &e1000_phylink_mac_ops);
+	if (IS_ERR(phylink))
+		return PTR_ERR(phylink);
+
+	adapter->phylink = phylink;
+	hw->forced_speed = SPEED_1000;
+	hw->forced_full_duplex = true;
+	hw->autoneg = 0;
+	adapter->fc_autoneg = 0;
+	hw->fc = E1000_FC_NONE;
+	hw->original_fc = hw->fc;
+
+	return 0;
+}
+
+static void e1000_phylink_destroy(struct e1000_adapter *adapter)
+{
+	if (!adapter->phylink)
+		return;
+
+	phylink_destroy(adapter->phylink);
+	adapter->phylink = NULL;
+}
+
 /**
  * e1000_probe - Device Initialization Routine
  * @pdev: PCI device information struct
@@ -1182,8 +1348,14 @@ static int e1000_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	adapter->wol = adapter->eeprom_wol;
 	device_set_wakeup_enable(&adapter->pdev->dev, adapter->wol);
 
-	/* Auto detect PHY address */
 	if (hw->mac_type == e1000_ce4100) {
+		err = e1000_phylink_init(adapter);
+		if (err)
+			goto err_phylink;
+	}
+
+	/* Auto detect PHY address */
+	if (hw->mac_type == e1000_ce4100 && !adapter->phylink) {
 		for (i = 0; i < 32; i++) {
 			hw->phy_addr = i;
 			e1000_read_phy_reg(hw, PHY_ID2, &tmp);
@@ -1192,13 +1364,20 @@ static int e1000_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 				break;
 		}
 
-		if (i >= 32)
+		if (i >= 32) {
+			err = -EIO;
 			goto err_eeprom;
+		}
 	}
 
 	/* reset the hardware with the new settings */
 	e1000_reset(adapter);
 
+	/* carrier off reporting is important to ethtool even BEFORE open; set
+	 * before the netdev is visible, as phylink may raise it once opened
+	 */
+	netif_carrier_off(netdev);
+
 	strcpy(netdev->name, "eth%d");
 	err = register_netdev(netdev);
 	if (err)
@@ -1216,9 +1395,6 @@ static int e1000_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	       ((hw->bus_width == e1000_bus_width_64) ? 64 : 32),
 	       netdev->dev_addr);
 
-	/* carrier off reporting is important to ethtool even BEFORE open */
-	netif_carrier_off(netdev);
-
 	e_info(probe, "Intel(R) PRO/1000 Network Connection\n");
 
 	cards_found++;
@@ -1227,6 +1403,8 @@ static int e1000_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 err_register:
 err_eeprom:
 	e1000_phy_hw_reset(hw);
+err_phylink:
+	e1000_phylink_destroy(adapter);
 
 	if (hw->flash_address)
 		iounmap(hw->flash_address);
@@ -1275,6 +1453,7 @@ static void e1000_remove(struct pci_dev *pdev)
 		cancel_work_sync(&adapter->reset_task);
 
 	e1000_phy_hw_reset(hw);
+	e1000_phylink_destroy(adapter);
 
 	kfree(adapter->tx_ring);
 	kfree(adapter->rx_ring);
@@ -1316,6 +1495,7 @@ static int e1000_sw_init(struct e1000_adapter *adapter)
 	e1000_irq_disable(adapter);
 
 	spin_lock_init(&adapter->stats_lock);
+	mutex_init(&adapter->phylink_lock);
 
 	set_bit(__E1000_DOWN, &adapter->flags);
 
@@ -1368,7 +1548,9 @@ int e1000_open(struct net_device *netdev)
 	if (test_bit(__E1000_TESTING, &adapter->flags))
 		return -EBUSY;
 
-	netif_carrier_off(netdev);
+	/* phylink_start() drops the carrier itself */
+	if (!adapter->phylink)
+		netif_carrier_off(netdev);
 
 	/* allocate transmit descriptors */
 	err = e1000_setup_all_tx_resources(adapter);
@@ -1414,6 +1596,13 @@ int e1000_open(struct net_device *netdev)
 	/* fire a link status change interrupt to start the watchdog */
 	ew32(ICS, E1000_ICS_LSC);
 
+	if (adapter->phylink) {
+		mutex_lock(&adapter->phylink_lock);
+		adapter->phylink_tx = true;
+		mutex_unlock(&adapter->phylink_lock);
+		phylink_start(adapter->phylink);
+	}
+
 	return E1000_SUCCESS;
 
 err_req_irq:
@@ -1453,6 +1642,9 @@ int e1000_close(struct net_device *netdev)
 	set_bit(__E1000_DOWN, &adapter->flags);
 	clear_bit(__E1000_RESETTING, &adapter->flags);
 
+	if (adapter->phylink)
+		phylink_stop(adapter->phylink);
+
 	e1000_down(adapter);
 	e1000_power_down_phy(adapter);
 	e1000_free_irq(adapter);
@@ -2397,6 +2589,9 @@ bool e1000_has_link(struct e1000_adapter *adapter)
 	struct e1000_hw *hw = &adapter->hw;
 	bool link_active = false;
 
+	if (adapter->phylink)
+		return READ_ONCE(adapter->phylink_up);
+
 	/* get_link_status is set on LSC (link status) interrupt or rx
 	 * sequence error interrupt (except on intel ce4100).
 	 * get_link_status will stay false until the
@@ -2444,7 +2639,7 @@ static void e1000_watchdog(struct work_struct *work)
 	u32 link, tctl;
 
 	link = e1000_has_link(adapter);
-	if ((netif_carrier_ok(netdev)) && link)
+	if (adapter->phylink || (netif_carrier_ok(netdev) && link))
 		goto link_up;
 
 	if (link) {
@@ -4777,6 +4972,9 @@ static int e1000_mii_ioctl(struct net_device *netdev, struct ifreq *ifr,
 	u16 mii_reg;
 	unsigned long flags;
 
+	if (adapter->phylink)
+		return phylink_mii_ioctl(adapter->phylink, ifr, cmd);
+
 	if (hw->media_type != e1000_media_type_copper)
 		return -EOPNOTSUPP;
 
@@ -4904,8 +5102,12 @@ static void __e1000_vlan_mode(struct e1000_adapter *adapter,
 			      netdev_features_t features)
 {
 	struct e1000_hw *hw = &adapter->hw;
+	bool phylink = adapter->phylink;
 	u32 ctrl;
 
+	/* phylink's link-up rewrites CTRL too */
+	if (phylink)
+		mutex_lock(&adapter->phylink_lock);
 	ctrl = er32(CTRL);
 	if (features & NETIF_F_HW_VLAN_CTAG_RX) {
 		/* enable VLAN tag insert/strip */
@@ -4915,6 +5117,8 @@ static void __e1000_vlan_mode(struct e1000_adapter *adapter,
 		ctrl &= ~E1000_CTRL_VME;
 	}
 	ew32(CTRL, ctrl);
+	if (phylink)
+		mutex_unlock(&adapter->phylink_lock);
 }
 static void e1000_vlan_filter_on_off(struct e1000_adapter *adapter,
 				     bool filter_on)
@@ -5083,6 +5287,7 @@ static int __e1000_shutdown(struct pci_dev *pdev, bool *enable_wake)
 
 	netif_device_detach(netdev);
 
+	rtnl_lock();
 	if (netif_running(netdev)) {
 		int count = E1000_CHECK_RESET_COUNT;
 
@@ -5090,9 +5295,10 @@ static int __e1000_shutdown(struct pci_dev *pdev, bool *enable_wake)
 			usleep_range(10000, 20000);
 
 		WARN_ON(test_bit(__E1000_RESETTING, &adapter->flags));
-		rtnl_lock();
+		/* Stop the PHY state machine too; the MAC handles WoL */
+		if (adapter->phylink)
+			phylink_suspend(adapter->phylink, false);
 		e1000_down(adapter);
-		rtnl_unlock();
 	}
 
 	status = er32(STATUS);
@@ -5148,6 +5354,7 @@ static int __e1000_shutdown(struct pci_dev *pdev, bool *enable_wake)
 
 	if (netif_running(netdev))
 		e1000_free_irq(adapter);
+	rtnl_unlock();
 
 	if (!test_and_set_bit(__E1000_DISABLED, &adapter->flags))
 		pci_disable_device(pdev);
@@ -5192,10 +5399,13 @@ static int e1000_resume(struct device *dev)
 	pci_enable_wake(pdev, PCI_D3hot, 0);
 	pci_enable_wake(pdev, PCI_D3cold, 0);
 
+	rtnl_lock();
 	if (netif_running(netdev)) {
 		err = e1000_request_irq(adapter);
-		if (err)
+		if (err) {
+			rtnl_unlock();
 			return err;
+		}
 	}
 
 	e1000_power_up_phy(adapter);
@@ -5204,8 +5414,12 @@ static int e1000_resume(struct device *dev)
 
 	e1000_init_manageability(adapter);
 
-	if (netif_running(netdev))
+	if (netif_running(netdev)) {
 		e1000_up(adapter);
+		if (adapter->phylink)
+			phylink_resume(adapter->phylink);
+	}
+	rtnl_unlock();
 
 	netif_device_attach(netdev);
 
@@ -5261,8 +5475,11 @@ static pci_ers_result_t e1000_io_error_detected(struct pci_dev *pdev,
 		return PCI_ERS_RESULT_DISCONNECT;
 	}
 
-	if (netif_running(netdev))
+	if (netif_running(netdev)) {
+		if (adapter->phylink)
+			phylink_stop(adapter->phylink);
 		e1000_down(adapter);
+	}
 
 	if (!test_and_set_bit(__E1000_DISABLED, &adapter->flags))
 		pci_disable_device(pdev);
@@ -5324,12 +5541,17 @@ static void e1000_io_resume(struct pci_dev *pdev)
 
 	e1000_init_manageability(adapter);
 
+	rtnl_lock();
 	if (netif_running(netdev)) {
 		if (e1000_up(adapter)) {
+			rtnl_unlock();
 			pr_info("can't bring device back up after reset\n");
 			return;
 		}
+		if (adapter->phylink)
+			phylink_start(adapter->phylink);
 	}
+	rtnl_unlock();
 
 	netif_device_attach(netdev);
 }

-- 
Git-155)

