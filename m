Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C2C606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 08:59:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=EkqZG+dm;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vBmOWWou
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E17336089D;
	Tue,  1 Dec 2026 08:59:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NTGLJ4wus5oZ; Tue,  1 Dec 2026 08:59:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4DB64607FA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796115550;
	b=PGtVun0WeJtyqpXuBCeDb8Z3L+wqCjpHL1EQjs/SbtCzLSt8XdisqA6GmSyEIeqnm/S1
	 gTDWezArM9xetaNVG3v8tgxrIv/TymOMCN7iDdo6TfxfxiRVxPkjaM/aA0jJH1QLV2zqt
	 uIVMXEPlKkebmgvpRCCKGXyOfmk/fGy3EWrIuG/FrKh48APuOVvrL+o5Gv6CwcGOnEvfR
	 bp1BVPUT3oCBVVeB1PHnlbrgDJIYl7VLIN7zVkwnupNvnkrVUZYidP9YMZYQQVhAtVbRm
	 3MG87NJd2XiLf5THyjlFAEf/q+919Uc4/Kuyrn4F45XD1kIelw9gvHr/sqduzvB3n+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796115550;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=d2860NLgu1LR3ZQ8peXD9QIMPs7O8agWr4DUr8rgHtA=;
	b=mMSUebEtL3b7HfxvYmLKL3X9SmmwpCvAY3ikPPrM48YWCUhQWACj7jpaBpMKxQDNHohn
	 mtenQPqy6q1Z+4MFjSHZXUB7xsijYJLD3KlIP9KELbEi1m4r8Lp+A4JcJ/sf/2uj5qHuU
	 1zdXF36XPBpIgFLOpft+opNP2LMq6NVRQJ5Q/PrLPLHaaLsvunnAQEE2DI9YhE3Wycf+v
	 o8DMX1npDGPr9H72yVQjde+rgyUYE+gTXMybxSDzbMEQj297kuAiv8p8PkIt2SoWqtpR6
	 Drt2OX03mEB85olqik3EZ7hjgwZNOWhBzBzyw6c02PqqarPTObrz9+6mLVYByHhYbMQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vBmOWWou;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796115550;
	bh=d2860NLgu1LR3ZQ8peXD9QIMPs7O8agWr4DUr8rgHtA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EkqZG+dmAxF4LK/msFheNmHzreH1D4e7Ln8tOfEg6Laz13B+kfNI9kxJqVz1c0AUD
	 /AT6OKC7elU0t/tCft4f08TeW5K9GG42TFS3sFiX/jklf+129xwIAqqdHqQrnTMHjn
	 OWOPm+YIlMzXXfDEenyQnSV6RIgfWH8nGmB6zZaPqW514Cexf7qvUK31XHzob7ytyo
	 iOQRwTyjL2jLfgA4p19boFhg77xS7vOBYGei0KMWfItNcLL9DDq44z3LO4Xmz3RHRN
	 fuEdRJ5PZ1OAqu4uxP30f3PaPTZzLjNIJsn+XYqIhQAgx/NVWsOj6TMRs9TVqS+kij
	 jHzmoHZKPo2ug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4DB64607FA;
	Tue,  1 Dec 2026 08:59:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DA68A765
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 08:59:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CB2FB607FA
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 08:59:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RrIHcYAcvB7s for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 08:59:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E08CE607F6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=vBmOWWou
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E08CE607F6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 08:59:04 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id BF5E64E41750;
 Tue,  1 Dec 2026 08:59:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 9021F603CB;
 Tue,  1 Dec 2026 08:59:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 50CC311EA0AB2; Tue, 01 Dec 2026 09:58:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796115540; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=d2860NLgu1LR3ZQ8peXD9QIMPs7O8agWr4DUr8rgHtA=;
 b=vBmOWWouAbJ6fP1uuZCt6um094WgB3BjBykwink7kVFtTG9P+KRiiCSBuKp3WCdc9bfPOv
 28tFUijwySTO6V8fNeRrTsfa8Av9PY7BipYSoZilxWBfvER+oPZCti3wt53xkmdruh3N6K
 hr1daU7gihla0ade6yfek9CehNM9k7V4xJ2v2c4dJfrx7WedoOucrm2QRTEw1iLJtK198t
 2Q/WSpc4TOe4ViSuTZu0Fkk6Vp3bHlVDI5dXTFVqKUyN4yV0q9Vx1mY9m3Izfs1TdqMGcQ
 QQtavnZNs0Ng4TYEQ1MLVQujPpbttxJKoVZ22rb3QURMESDFerFkWV8yeZInKg==
Message-ID: <4f29e730-b8e0-447f-8418-fd11907ced81@bootlin.com>
Date: Tue, 1 Dec 2026 09:58:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next 2/4] e1000: use phylink for a CE4100 fixed link
To: Joseph Telaak <joseph@telaak.dev>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-2-21e6f1c816a0@telaak.dev>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261201-e1000-phylink-v1-2-21e6f1c816a0@telaak.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Joseph,

On 12/1/26 08:21, Joseph Telaak wrote:
> The CE4100 GbE MAC's only interface is RGMII. Wired straight to a switch
> port, it has no PHY on its MDIO bus: the PHY scan finds nothing and probe
> fails.
> 
> If the device's OF node has a fixed-link, create a phylink instance from
> the node and let it own the link. The MAC is forced to the speed, duplex
> and pause phylink resolves, with transmit enabled on link up and
> disabled on link down; a mutex orders this against MAC resets and the
> driver's VLAN and transmit setup. Link state, ethtool link and pause
> settings, autonegotiation restart and the MII ioctls go to phylink,
> which is started and stopped with the interface, across suspend and in
> PCI error recovery. e1000's own PHY accesses are refused. Only rgmii phy
> modes are accepted, since the MAC's only interface is RGMII.
> 
> A failed PHY scan now returns -EIO itself, as phylink setup leaves err
> cleared. Without a fixed-link, nothing changes at run time; E1000 now
> selects PHYLINK.

Nice to see some steps to use phylink in these drivers. I wonder what's
the amount of work to port "the rest" of the PHY logoc to phylink too here,
likely quite a bit with the NIC handling the PHY in most cases...

> 
> Signed-off-by: Joseph Telaak <joseph@telaak.dev>
> ---
>  drivers/net/ethernet/intel/Kconfig               |   1 +
>  drivers/net/ethernet/intel/e1000/e1000.h         |   6 +
>  drivers/net/ethernet/intel/e1000/e1000_ethtool.c |  36 ++++
>  drivers/net/ethernet/intel/e1000/e1000_hw.c      |  79 +++++++-
>  drivers/net/ethernet/intel/e1000/e1000_hw.h      |   5 +
>  drivers/net/ethernet/intel/e1000/e1000_main.c    | 220 ++++++++++++++++++++++-
>  6 files changed, 335 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/net/ethernet/intel/Kconfig b/drivers/net/ethernet/intel/Kconfig
> index bd0dd8c28352..afc11b93bbd6 100644
> --- a/drivers/net/ethernet/intel/Kconfig
> +++ b/drivers/net/ethernet/intel/Kconfig
> @@ -45,6 +45,7 @@ config E100
>  config E1000
>  	tristate "Intel(R) PRO/1000 Gigabit Ethernet support"
>  	depends on PCI && HAS_IOPORT
> +	select PHYLINK
>  	help
>  	  This driver supports Intel(R) PRO/1000 gigabit ethernet family of
>  	  adapters.  For more information on how to identify your adapter, go
> diff --git a/drivers/net/ethernet/intel/e1000/e1000.h b/drivers/net/ethernet/intel/e1000/e1000.h
> index ea6ccf4b728b..0c1986e16d76 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000.h
> +++ b/drivers/net/ethernet/intel/e1000/e1000.h
> @@ -42,6 +42,7 @@
>  #include <linux/mii.h>
>  #include <linux/ethtool.h>
>  #include <linux/if_vlan.h>
> +#include <linux/phylink.h>
>  
>  #define BAR_0		0
>  #define BAR_1		1
> @@ -272,6 +273,11 @@ struct e1000_adapter {
>  
>  	/* structs defined in e1000_hw.h */
>  	struct e1000_hw hw;
> +	struct phylink *phylink;
> +	struct phylink_config phylink_config;
> +	/* phylink's link state vs. MAC resets and TX enable */
> +	struct mutex phylink_lock;
> +	bool phylink_up;
>  	struct e1000_hw_stats stats;
>  	struct e1000_phy_info phy_info;
>  	struct e1000_phy_stats phy_stats;
> diff --git a/drivers/net/ethernet/intel/e1000/e1000_ethtool.c b/drivers/net/ethernet/intel/e1000/e1000_ethtool.c
> index 925f10206cdd..2ba7ce255c66 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000_ethtool.c
> +++ b/drivers/net/ethernet/intel/e1000/e1000_ethtool.c
> @@ -90,6 +90,9 @@ static int e1000_get_link_ksettings(struct net_device *netdev,
>  	struct e1000_hw *hw = &adapter->hw;
>  	u32 supported, advertising;
>  
> +	if (adapter->phylink)
> +		return phylink_ethtool_ksettings_get(adapter->phylink, cmd);
> +
>  	if (hw->media_type == e1000_media_type_copper) {
>  		supported = (SUPPORTED_10baseT_Half |
>  			     SUPPORTED_10baseT_Full |
> @@ -168,6 +171,9 @@ static int e1000_set_link_ksettings(struct net_device *netdev,
>  	struct e1000_hw *hw = &adapter->hw;
>  	u32 advertising;
>  
> +	if (adapter->phylink)
> +		return phylink_ethtool_ksettings_set(adapter->phylink, cmd);
> +
>  	ethtool_convert_link_mode_to_legacy_u32(&advertising,
>  						cmd->link_modes.advertising);
>  
> @@ -250,6 +256,11 @@ static void e1000_get_pauseparam(struct net_device *netdev,
>  	struct e1000_adapter *adapter = netdev_priv(netdev);
>  	struct e1000_hw *hw = &adapter->hw;
>  
> +	if (adapter->phylink) {
> +		phylink_ethtool_get_pauseparam(adapter->phylink, pause);
> +		return;
> +	}
> +
>  	pause->autoneg =
>  		(adapter->fc_autoneg ? AUTONEG_ENABLE : AUTONEG_DISABLE);
>  
> @@ -270,6 +281,9 @@ static int e1000_set_pauseparam(struct net_device *netdev,
>  	struct e1000_hw *hw = &adapter->hw;
>  	int retval = 0;
>  
> +	if (adapter->phylink)
> +		return phylink_ethtool_set_pauseparam(adapter->phylink, pause);
> +
>  	adapter->fc_autoneg = pause->autoneg;
>  
>  	while (test_and_set_bit(__E1000_RESETTING, &adapter->flags))
> @@ -349,6 +363,9 @@ static void e1000_get_regs(struct net_device *netdev, struct ethtool_regs *regs,
>  	regs_buff[11] = er32(TIDV);
>  
>  	regs_buff[12] = hw->phy_type;  /* PHY type (IGP=1, M88=0) */
> +	if (adapter->phylink)	/* no PHY of the MAC's: leave its words zero */
> +		goto no_phy;
> +
>  	if (hw->phy_type == e1000_phy_igp) {
>  		e1000_write_phy_reg(hw, IGP01E1000_PHY_PAGE_SELECT,
>  				    IGP01E1000_PHY_AGC_A);
> @@ -403,6 +420,7 @@ static void e1000_get_regs(struct net_device *netdev, struct ethtool_regs *regs,
>  	e1000_read_phy_reg(hw, PHY_1000T_STATUS, &phy_data);
>  	regs_buff[24] = (u32)phy_data;  /* phy local receiver status */
>  	regs_buff[25] = regs_buff[24];  /* phy remote receiver status */
> +no_phy:
>  	if (hw->mac_type >= e1000_82540 &&
>  	    hw->media_type == e1000_media_type_copper) {
>  		regs_buff[26] = er32(MANC);
> @@ -1452,6 +1470,14 @@ static int e1000_run_loopback_test(struct e1000_adapter *adapter)
>  
>  static int e1000_loopback_test(struct e1000_adapter *adapter, u64 *data)
>  {
> +	/* Under phylink the MAC has no PHY of its own to loop back
> +	 * through, so the test is skipped and reports a pass.
> +	 */
> +	if (adapter->phylink) {
> +		*data = 0;
> +		return 0;
> +	}
> +
>  	*data = e1000_setup_desc_rings(adapter);
>  	if (*data)
>  		goto out;
> @@ -1470,6 +1496,13 @@ static int e1000_loopback_test(struct e1000_adapter *adapter, u64 *data)
>  static int e1000_link_test(struct e1000_adapter *adapter, u64 *data)
>  {
>  	struct e1000_hw *hw = &adapter->hw;
> +
> +	/* Under phylink the MAC's link is forced; ask phylink */
> +	if (adapter->phylink) {
> +		*data = !adapter->phylink_up;
> +		return *data;
> +	}
> +
>  	*data = 0;
>  	if (hw->media_type == e1000_media_type_internal_serdes) {
>  		int i = 0;
> @@ -1802,6 +1835,9 @@ static int e1000_nway_reset(struct net_device *netdev)
>  {
>  	struct e1000_adapter *adapter = netdev_priv(netdev);
>  
> +	if (adapter->phylink)
> +		return phylink_ethtool_nway_reset(adapter->phylink);
> +
>  	if (netif_running(netdev))
>  		e1000_reinit_locked(adapter);
>  	return 0;
> diff --git a/drivers/net/ethernet/intel/e1000/e1000_hw.c b/drivers/net/ethernet/intel/e1000/e1000_hw.c
> index 0e5de52b1067..58e2d23009a7 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000_hw.c
> +++ b/drivers/net/ethernet/intel/e1000/e1000_hw.c
> @@ -747,8 +747,12 @@ s32 e1000_setup_link(struct e1000_hw *hw)
>  	}
>  
>  	/* Call the necessary subroutine to configure the link. */
> -	ret_val = (hw->media_type == e1000_media_type_copper) ?
> -	    e1000_setup_copper_link(hw) : e1000_setup_fiber_serdes_link(hw);
> +	if (hw->phylink)
> +		ret_val = e1000_setup_forced_link(hw);
> +	else if (hw->media_type == e1000_media_type_copper)
> +		ret_val = e1000_setup_copper_link(hw);
> +	else
> +		ret_val = e1000_setup_fiber_serdes_link(hw);
>  
>  	/* Initialize the flow control address, type, and PAUSE timer
>  	 * registers to their default values.  This is done even if flow
> @@ -763,6 +767,17 @@ s32 e1000_setup_link(struct e1000_hw *hw)
>  
>  	ew32(FCTTV, hw->fc_pause_time);
>  
> +	e1000_set_fc_watermarks(hw);
> +
> +	return ret_val;
> +}
> +
> +/**
> + * e1000_set_fc_watermarks - set the flow control receive thresholds
> + * @hw: Struct containing variables accessed by shared code
> + */
> +void e1000_set_fc_watermarks(struct e1000_hw *hw)
> +{
>  	/* Set the flow control receive threshold registers.  Normally,
>  	 * these registers will be set to a default threshold that may be
>  	 * adjusted later by the driver's runtime code.  However, if the
> @@ -785,7 +800,6 @@ s32 e1000_setup_link(struct e1000_hw *hw)
>  			ew32(FCRTH, hw->fc_high_water);
>  		}
>  	}
> -	return ret_val;
>  }
>  
>  /**
> @@ -1407,6 +1421,50 @@ static s32 e1000_copper_link_postconfig(struct e1000_hw *hw)
>  	return E1000_SUCCESS;
>  }
>  
> +/**
> + * e1000_setup_forced_link - force the MAC to the link phylink resolved
> + * @hw: Struct containing variables accessed by shared code
> + *
> + * phylink owns the link, so set speed, duplex and link up in the MAC from
> + * what it last reported rather than from autonegotiation.
> + *
> + * Return: E1000_SUCCESS, or the error from setting flow control.
> + */
> +s32 e1000_setup_forced_link(struct e1000_hw *hw)
> +{
> +	u32 ctrl, ctrl_aux;
> +
> +	ctrl_aux = er32(CTL_AUX);
> +	ctrl_aux &= ~E1000_CTL_AUX_RMII;
> +	ew32(CTL_AUX, ctrl_aux);
> +
> +	ctrl = er32(CTRL);
> +	ctrl &= ~(E1000_CTRL_ASDE | E1000_CTRL_SPD_SEL | E1000_CTRL_FD);
> +	ctrl |= E1000_CTRL_SLU | E1000_CTRL_FRCSPD | E1000_CTRL_FRCDPX;
> +
> +	switch (hw->forced_speed) {
> +	case SPEED_1000:
> +		ctrl |= E1000_CTRL_SPD_1000;
> +		break;
> +	case SPEED_100:
> +		ctrl |= E1000_CTRL_SPD_100;
> +		break;
> +	default:
> +		ctrl |= E1000_CTRL_SPD_10;
> +		break;
> +	}
> +
> +	if (hw->forced_full_duplex)
> +		ctrl |= E1000_CTRL_FD;
> +
> +	ew32(CTRL, ctrl);
> +	E1000_WRITE_FLUSH();
> +
> +	e1000_config_collision_dist(hw);
> +
> +	return e1000_force_mac_fc(hw);
> +}
> +
>  /**
>   * e1000_setup_copper_link - phy/speed/duplex setting
>   * @hw: Struct containing variables accessed by shared code
> @@ -2375,6 +2433,12 @@ s32 e1000_check_for_link(struct e1000_hw *hw)
>  	s32 ret_val;
>  	u16 phy_data;
>  
> +	/* phylink tracks the link, with no PHY access from here */
> +	if (hw->phylink) {
> +		hw->get_link_status = false;
> +		return E1000_SUCCESS;
> +	}
> +
>  	er32(CTRL);
>  	status = er32(STATUS);
>  
> @@ -2787,6 +2851,9 @@ s32 e1000_read_phy_reg(struct e1000_hw *hw, u32 reg_addr, u16 *phy_data)
>  	u32 ret_val;
>  	unsigned long flags;
>  
> +	if (hw->phylink)
> +		return -E1000_ERR_PHY;
> +
>  	spin_lock_irqsave(&e1000_phy_lock, flags);
>  
>  	if ((hw->phy_type == e1000_phy_igp) &&
> @@ -2924,6 +2991,9 @@ s32 e1000_write_phy_reg(struct e1000_hw *hw, u32 reg_addr, u16 phy_data)
>  	u32 ret_val;
>  	unsigned long flags;
>  
> +	if (hw->phylink)
> +		return -E1000_ERR_PHY;
> +
>  	spin_lock_irqsave(&e1000_phy_lock, flags);
>  
>  	if ((hw->phy_type == e1000_phy_igp) &&
> @@ -3041,6 +3111,9 @@ s32 e1000_phy_hw_reset(struct e1000_hw *hw)
>  	u32 ctrl, ctrl_ext;
>  	u32 led_ctrl;
>  
> +	if (hw->phylink)
> +		return E1000_SUCCESS;
> +
>  	e_dbg("Resetting Phy...\n");
>  
>  	if (hw->mac_type > e1000_82543) {
> diff --git a/drivers/net/ethernet/intel/e1000/e1000_hw.h b/drivers/net/ethernet/intel/e1000/e1000_hw.h
> index 95cdd17134e5..c28f811fadb0 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000_hw.h
> +++ b/drivers/net/ethernet/intel/e1000/e1000_hw.h
> @@ -271,6 +271,8 @@ void e1000_set_media_type(struct e1000_hw *hw);
>  
>  /* Link Configuration */
>  s32 e1000_setup_link(struct e1000_hw *hw);
> +s32 e1000_setup_forced_link(struct e1000_hw *hw);
> +void e1000_set_fc_watermarks(struct e1000_hw *hw);
>  s32 e1000_phy_setup_autoneg(struct e1000_hw *hw);
>  void e1000_config_collision_dist(struct e1000_hw *hw);
>  s32 e1000_check_for_link(struct e1000_hw *hw);
> @@ -1388,6 +1390,9 @@ struct e1000_hw {
>  	e1000_dsp_config dsp_config_state;
>  	bool get_link_status;
>  	bool serdes_has_link;
> +	bool phylink;			/* link managed by phylink */

Not extremely familiar with that driver, but can't we just
check if the struct phylink *phylink pointer is set in the
e1000_adapter struct instead of maintaining a bool here ?

> +	bool forced_full_duplex;
> +	u16 forced_speed;
>  	bool tbi_compatibility_en;
>  	bool tbi_compatibility_on;
>  	bool laa_is_present;
> diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
> index a52fff0259a1..2343252b89fa 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000_main.c
> +++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
> @@ -7,6 +7,8 @@
>  #include <linux/prefetch.h>
>  #include <linux/bitops.h>
>  #include <linux/if_vlan.h>
> +#include <linux/of_mdio.h>
> +#include <linux/of_net.h>
>  
>  char e1000_driver_name[] = "e1000";
>  static char e1000_driver_string[] = "Intel(R) PRO/1000 Network Driver";
> @@ -364,7 +366,12 @@ static void e1000_configure(struct e1000_adapter *adapter)
>  	e1000_restore_vlan(adapter);
>  	e1000_init_manageability(adapter);
>  
> +	/* phylink's link-up rewrites TCTL too */
> +	if (adapter->hw.phylink)
> +		mutex_lock(&adapter->phylink_lock);
>  	e1000_configure_tx(adapter);
> +	if (adapter->hw.phylink)
> +		mutex_unlock(&adapter->phylink_lock);
>  	e1000_setup_rctl(adapter);
>  	e1000_configure_rx(adapter);
>  	/* call E1000_DESC_UNUSED which always leaves
> @@ -393,6 +400,14 @@ int e1000_up(struct e1000_adapter *adapter)
>  
>  	netif_wake_queue(adapter->netdev);
>  
> +	/* phylink does not report a link it still has after a reset */
> +	if (hw->phylink) {
> +		mutex_lock(&adapter->phylink_lock);
> +		if (adapter->phylink_up)
> +			ew32(TCTL, er32(TCTL) | E1000_TCTL_EN);
> +		mutex_unlock(&adapter->phylink_lock);
> +	}
> +
>  	/* fire a link change interrupt to start the watchdog */
>  	ew32(ICS, E1000_ICS_LSC);
>  	return 0;
> @@ -505,8 +520,10 @@ void e1000_down(struct e1000_adapter *adapter)
>  	 * bit to decide whether it should enable transmits again). Such
>  	 * a race condition would result into transmission being disabled
>  	 * in the hardware until the next IFF_DOWN+IFF_UP cycle.
> +	 * With phylink, the carrier is phylink's.
>  	 */
> -	netif_carrier_off(netdev);
> +	if (!hw->phylink)
> +		netif_carrier_off(netdev);
>  
>  	netif_queue_set_napi(netdev, 0, NETDEV_QUEUE_TYPE_RX, NULL);
>  	netif_queue_set_napi(netdev, 0, NETDEV_QUEUE_TYPE_TX, NULL);
> @@ -520,8 +537,11 @@ void e1000_down(struct e1000_adapter *adapter)
>  	 */
>  	e1000_down_and_stop(adapter);
>  
> -	adapter->link_speed = 0;
> -	adapter->link_duplex = 0;
> +	/* phylink reports no new link after the reset: keep this one */
> +	if (!hw->phylink) {
> +		adapter->link_speed = 0;
> +		adapter->link_duplex = 0;
> +	}
>  
>  	e1000_reset(adapter);
>  	e1000_clean_all_tx_rings(adapter);
> @@ -542,7 +562,7 @@ void e1000_reinit_locked(struct e1000_adapter *adapter)
>  	clear_bit(__E1000_RESETTING, &adapter->flags);
>  }
>  
> -void e1000_reset(struct e1000_adapter *adapter)
> +static void __e1000_reset(struct e1000_adapter *adapter)
>  {
>  	struct e1000_hw *hw = &adapter->hw;
>  	u32 pba = 0, tx_space, min_tx_space, min_rx_space;
> @@ -697,6 +717,18 @@ void e1000_reset(struct e1000_adapter *adapter)
>  	e1000_release_manageability(adapter);
>  }
>  
> +void e1000_reset(struct e1000_adapter *adapter)
> +{
> +	if (!adapter->hw.phylink) {
> +		__e1000_reset(adapter);
> +		return;
> +	}
> +
> +	mutex_lock(&adapter->phylink_lock);
> +	__e1000_reset(adapter);
> +	mutex_unlock(&adapter->phylink_lock);
> +}
> +
>  /* Dump the eeprom for users having checksum issues */
>  static void e1000_dump_eeprom(struct e1000_adapter *adapter)
>  {
> @@ -901,6 +933,131 @@ static int e1000_init_hw_struct(struct e1000_adapter *adapter,
>  	return 0;
>  }
>  
> +static struct e1000_adapter *e1000_from_phylink(struct phylink_config *config)
> +{
> +	return netdev_priv(to_net_dev(config->dev));
> +}
> +
> +static void e1000_mac_config(struct phylink_config *config, unsigned int mode,
> +			     const struct phylink_link_state *state)
> +{
> +}
> +
> +static void e1000_mac_link_down(struct phylink_config *config,
> +				unsigned int mode, phy_interface_t interface)
> +{
> +	struct e1000_adapter *adapter = e1000_from_phylink(config);
> +	struct e1000_hw *hw = &adapter->hw;
> +
> +	mutex_lock(&adapter->phylink_lock);
> +	adapter->phylink_up = false;
> +	adapter->link_speed = 0;
> +	adapter->link_duplex = 0;
> +	ew32(TCTL, er32(TCTL) & ~E1000_TCTL_EN);
> +	mutex_unlock(&adapter->phylink_lock);
> +}
> +
> +static void e1000_mac_link_up(struct phylink_config *config,
> +			      struct phy_device *phy, unsigned int mode,
> +			      phy_interface_t interface, int speed, int duplex,
> +			      bool tx_pause, bool rx_pause)
> +{
> +	struct e1000_adapter *adapter = e1000_from_phylink(config);
> +	struct e1000_hw *hw = &adapter->hw;
> +
> +	mutex_lock(&adapter->phylink_lock);
> +	hw->forced_speed = speed;
> +	hw->forced_full_duplex = duplex == DUPLEX_FULL;
> +	if (tx_pause && rx_pause)
> +		hw->fc = E1000_FC_FULL;
> +	else if (tx_pause)
> +		hw->fc = E1000_FC_TX_PAUSE;
> +	else if (rx_pause)
> +		hw->fc = E1000_FC_RX_PAUSE;
> +	else
> +		hw->fc = E1000_FC_NONE;
> +	hw->original_fc = hw->fc;
> +
> +	e1000_setup_forced_link(hw);
> +	e1000_set_fc_watermarks(hw);
> +
> +	adapter->link_speed = speed;
> +	adapter->link_duplex = duplex == DUPLEX_FULL ? FULL_DUPLEX :
> +						       HALF_DUPLEX;
> +	adapter->tx_timeout_factor = speed == SPEED_10 ? 16 : 1;
> +	adapter->phylink_up = true;
> +
> +	if (!test_bit(__E1000_DOWN, &adapter->flags))
> +		ew32(TCTL, er32(TCTL) | E1000_TCTL_EN);
> +	mutex_unlock(&adapter->phylink_lock);
> +}
> +
> +static const struct phylink_mac_ops e1000_phylink_mac_ops = {
> +	.mac_config = e1000_mac_config,
> +	.mac_link_down = e1000_mac_link_down,
> +	.mac_link_up = e1000_mac_link_up,
> +};
> +
> +/**
> + * e1000_phylink_init - hand the link of a CE4100 to phylink
> + * @adapter: board private structure
> + *
> + * If the device's OF node has a fixed-link, let phylink manage the link
> + * and force the MAC to whatever it resolves. Without one, the MAC
> + * manages its PHY itself as before.
> + *
> + * Return: 0 if phylink is not used or is set up, else an error.
> + */
> +static int e1000_phylink_init(struct e1000_adapter *adapter)
> +{
> +	struct device_node *np = adapter->pdev->dev.of_node;
> +	struct phylink_config *config = &adapter->phylink_config;
> +	struct e1000_hw *hw = &adapter->hw;
> +	phy_interface_t interface;
> +	struct phylink *phylink;
> +
> +	if (!np || !of_phy_is_fixed_link(np))
> +		return 0;
> +
> +	if (of_get_phy_mode(np, &interface) ||
> +	    !phy_interface_mode_is_rgmii(interface)) {
> +		e_dev_err("phylink needs an rgmii phy-mode\n");

phylink is an internal framework, mentionning it in an error log
is only going to bring confusion :)

> +		return -EINVAL;
> +	}
> +
> +	config->dev = &adapter->netdev->dev;
> +	config->type = PHYLINK_NETDEV;
> +	config->mac_managed_pm = true;
> +	config->mac_capabilities = MAC_SYM_PAUSE | MAC_ASYM_PAUSE | MAC_10 |
> +				   MAC_100 | MAC_1000FD;
> +	phy_interface_set_rgmii(config->supported_interfaces);
> +
> +	phylink = phylink_create(config, of_fwnode_handle(np), interface,
> +				 &e1000_phylink_mac_ops);
> +	if (IS_ERR(phylink))
> +		return PTR_ERR(phylink);
> +
> +	adapter->phylink = phylink;
> +	hw->phylink = true;
> +	hw->forced_speed = SPEED_1000;
> +	hw->forced_full_duplex = true;
> +	hw->autoneg = 0;
> +	adapter->fc_autoneg = 0;
> +	hw->fc = E1000_FC_NONE;
> +	hw->original_fc = hw->fc;
> +
> +	return 0;
> +}
> +
> +static void e1000_phylink_destroy(struct e1000_adapter *adapter)
> +{
> +	if (!adapter->phylink)
> +		return;
> +
> +	phylink_destroy(adapter->phylink);
> +	adapter->phylink = NULL;
> +}
> +
>  /**
>   * e1000_probe - Device Initialization Routine
>   * @pdev: PCI device information struct
> @@ -1182,8 +1339,14 @@ static int e1000_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
>  	adapter->wol = adapter->eeprom_wol;
>  	device_set_wakeup_enable(&adapter->pdev->dev, adapter->wol);
>  
> -	/* Auto detect PHY address */
>  	if (hw->mac_type == e1000_ce4100) {
> +		err = e1000_phylink_init(adapter);
> +		if (err)
> +			goto err_eeprom;
> +	}
> +
> +	/* Auto detect PHY address */
> +	if (hw->mac_type == e1000_ce4100 && !hw->phylink) {
>  		for (i = 0; i < 32; i++) {
>  			hw->phy_addr = i;
>  			e1000_read_phy_reg(hw, PHY_ID2, &tmp);
> @@ -1192,8 +1355,10 @@ static int e1000_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
>  				break;
>  		}
>  
> -		if (i >= 32)
> +		if (i >= 32) {
> +			err = -EIO;
>  			goto err_eeprom;
> +		}
>  	}
>  
>  	/* reset the hardware with the new settings */
> @@ -1225,6 +1390,7 @@ static int e1000_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
>  	return 0;
>  
>  err_register:
> +	e1000_phylink_destroy(adapter);
>  err_eeprom:
>  	e1000_phy_hw_reset(hw);
>  
> @@ -1270,6 +1436,8 @@ static void e1000_remove(struct pci_dev *pdev)
>  
>  	unregister_netdev(netdev);
>  
> +	e1000_phylink_destroy(adapter);
> +
>  	/* Only kill reset task if adapter is not resetting */
>  	if (!test_bit(__E1000_RESETTING, &adapter->flags))
>  		cancel_work_sync(&adapter->reset_task);
> @@ -1316,6 +1484,7 @@ static int e1000_sw_init(struct e1000_adapter *adapter)
>  	e1000_irq_disable(adapter);
>  
>  	spin_lock_init(&adapter->stats_lock);
> +	mutex_init(&adapter->phylink_lock);
>  
>  	set_bit(__E1000_DOWN, &adapter->flags);
>  
> @@ -1414,6 +1583,9 @@ int e1000_open(struct net_device *netdev)
>  	/* fire a link status change interrupt to start the watchdog */
>  	ew32(ICS, E1000_ICS_LSC);
>  
> +	if (adapter->phylink)
> +		phylink_start(adapter->phylink);
> +
>  	return E1000_SUCCESS;
>  
>  err_req_irq:
> @@ -1453,6 +1625,9 @@ int e1000_close(struct net_device *netdev)
>  	set_bit(__E1000_DOWN, &adapter->flags);
>  	clear_bit(__E1000_RESETTING, &adapter->flags);
>  
> +	if (adapter->phylink)
> +		phylink_stop(adapter->phylink);
> +
>  	e1000_down(adapter);
>  	e1000_power_down_phy(adapter);
>  	e1000_free_irq(adapter);
> @@ -2397,6 +2572,9 @@ bool e1000_has_link(struct e1000_adapter *adapter)
>  	struct e1000_hw *hw = &adapter->hw;
>  	bool link_active = false;
>  
> +	if (hw->phylink)
> +		return adapter->phylink_up;
> +
>  	/* get_link_status is set on LSC (link status) interrupt or rx
>  	 * sequence error interrupt (except on intel ce4100).
>  	 * get_link_status will stay false until the
> @@ -2444,7 +2622,7 @@ static void e1000_watchdog(struct work_struct *work)
>  	u32 link, tctl;
>  
>  	link = e1000_has_link(adapter);
> -	if ((netif_carrier_ok(netdev)) && link)
> +	if (hw->phylink || (netif_carrier_ok(netdev) && link))
>  		goto link_up;
>  
>  	if (link) {
> @@ -4777,6 +4955,9 @@ static int e1000_mii_ioctl(struct net_device *netdev, struct ifreq *ifr,
>  	u16 mii_reg;
>  	unsigned long flags;
>  
> +	if (adapter->phylink)
> +		return phylink_mii_ioctl(adapter->phylink, ifr, cmd);
> +
>  	if (hw->media_type != e1000_media_type_copper)
>  		return -EOPNOTSUPP;
>  
> @@ -4906,6 +5087,9 @@ static void __e1000_vlan_mode(struct e1000_adapter *adapter,
>  	struct e1000_hw *hw = &adapter->hw;
>  	u32 ctrl;
>  
> +	/* phylink's link-up rewrites CTRL too */
> +	if (hw->phylink)
> +		mutex_lock(&adapter->phylink_lock);
>  	ctrl = er32(CTRL);
>  	if (features & NETIF_F_HW_VLAN_CTAG_RX) {
>  		/* enable VLAN tag insert/strip */
> @@ -4915,6 +5099,8 @@ static void __e1000_vlan_mode(struct e1000_adapter *adapter,
>  		ctrl &= ~E1000_CTRL_VME;
>  	}
>  	ew32(CTRL, ctrl);
> +	if (hw->phylink)
> +		mutex_unlock(&adapter->phylink_lock);
>  }
>  static void e1000_vlan_filter_on_off(struct e1000_adapter *adapter,
>  				     bool filter_on)
> @@ -5091,6 +5277,8 @@ static int __e1000_shutdown(struct pci_dev *pdev, bool *enable_wake)
>  
>  		WARN_ON(test_bit(__E1000_RESETTING, &adapter->flags));
>  		rtnl_lock();
> +		if (adapter->phylink)
> +			phylink_suspend(adapter->phylink, !!adapter->wol);
>  		e1000_down(adapter);
>  		rtnl_unlock();
>  	}
> @@ -5204,8 +5392,14 @@ static int e1000_resume(struct device *dev)
>  
>  	e1000_init_manageability(adapter);
>  
> -	if (netif_running(netdev))
> +	if (netif_running(netdev)) {
>  		e1000_up(adapter);
> +		if (adapter->phylink) {
> +			rtnl_lock();
> +			phylink_resume(adapter->phylink);
> +			rtnl_unlock();
> +		}
> +	}
>  
>  	netif_device_attach(netdev);
>  
> @@ -5261,8 +5455,11 @@ static pci_ers_result_t e1000_io_error_detected(struct pci_dev *pdev,
>  		return PCI_ERS_RESULT_DISCONNECT;
>  	}
>  
> -	if (netif_running(netdev))
> +	if (netif_running(netdev)) {
> +		if (adapter->phylink)
> +			phylink_stop(adapter->phylink);
>  		e1000_down(adapter);
> +	}
>  
>  	if (!test_and_set_bit(__E1000_DISABLED, &adapter->flags))
>  		pci_disable_device(pdev);
> @@ -5329,6 +5526,11 @@ static void e1000_io_resume(struct pci_dev *pdev)
>  			pr_info("can't bring device back up after reset\n");
>  			return;
>  		}
> +		if (adapter->phylink) {
> +			rtnl_lock();
> +			phylink_start(adapter->phylink);
> +			rtnl_unlock();
> +		}
>  	}
>  
>  	netif_device_attach(netdev);
> 

Overall this is a step in the right direction. It's still a bit sad that
this is only a partial port to phylink, and given the tests I've been
running on Intel drivers, it's likely that features such as FC, eee, WoL
and so on will behave pretty differently now depending on wether the phylink
path is used or not.

In an ideal world, we'd go all-in and have the whole thing switched to phylink
and add what's currently missing in phylink to cover that, but OTOH it's still
bringing some value, so let's see how this goes :)

Thanks,

Maxime

