Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA870606A31F
	for <intel-wired-lan@archiver.kernel.org>; Tue, 29 Dec 2026 16:18:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=GxzO9mLm;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DH7ZVCKy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A7C3840354;
	Tue, 29 Dec 2026 16:18:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zOXgz1N6uSKY; Tue, 29 Dec 2026 16:18:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CC76640359
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798561101;
	b=g1ORiTdijLpNpplU7/7k/L0UI+HsIzyeXW1/qV0ceCByi4QbbuyfwvOptygJnM50kjvv
	 iRV05cFncGPo45HbIJiQIgFx9AWEln8SW5Q6w0662FrpOHDVXsJHJshnCIH50xok4mZ3D
	 L/vxdwcWz6WztvXByktij6hLmpvavTdF6e7lJY1o7cCl/Rfeg5mBf62iJWzCnQInpjM3U
	 08dFk4nCx6t/jZ1mnECJ+RVmJY+24q8Bdb0AeJw4mz3V/vdEBjLI0oMt9X8J/ncS7oAVf
	 T1dm0I8qQpwMnZGbgcf1iA4tAJc+9os6ktTnakZDXWFcxz+uCpfPIhNg6pnVOQ4iQyg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561101;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=pNk5kOXi7GmA3NbRd9iQ0yrMZST4sC66zLlr8grBS6Q=;
	b=SQmK+eqiClTK34ChWf3tCsHN3ca7cxIqLA4fSjPglBj6dGpmqsaKxlruuvTHFnt+e3Ve
	 n7Ee0nmAx1pL8tym4zYyUrnczXuLLaR8llrnIUWknu0s/F8YIFifdC9Gsb9KTC1T7i/IW
	 g35HT2cVjYALeLhqTmt+OetHYLgPGm9oEVrc01hw4b/0XU1a+pe89fi/tJkqPL+K528sm
	 VxIXzbSKDjaHeQt5ZZTSRqIdoSzuTQwMLQY4ns/g5k+I8zEhxoO70WsyULI60dkCTKqFf
	 8PhaSRcPzHuyxwMgGWeoJyqgwni3MX4225A6DzaeGf7hZUpak5WAP2xVVP9by5BaCaA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798561101;
	bh=pNk5kOXi7GmA3NbRd9iQ0yrMZST4sC66zLlr8grBS6Q=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=GxzO9mLmeXmexpWBLe5haAU44c43tp/6x253wSBJirSpQXng/jrk+Sr+7zVXjiqqu
	 BpUIXqUU0JrJ/xf/qcSd9L67SAIyQmtPAFhA6UazZQCkJgtWTPiRG68owOX9kKHd++
	 sBN5/614DTzFvLfPp8ewANLeQbraiQiQx1oxftbv+zYAutRo9nqayk6vp6W8/v4WPx
	 QWAXt5gS84v8h77yP26EflflhEbzdpsYHXTlQWz0SB6KbMUsNQ+1jh1cveMqAV2rXo
	 U04i9twqLudWIuO/b1h290fDJdeK/jNtCwx1/nAPnigaYZwBeflt+hP0mbXqf/g7vD
	 r8uwRRbASoNvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CC76640359;
	Tue, 29 Dec 2026 16:18:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5EA5043
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 16:18:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 507CB606D5
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 16:18:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y6uJ6yPMw_Xp for <intel-wired-lan@lists.osuosl.org>;
 Tue, 29 Dec 2026 16:18:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5551C606D0
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=DH7ZVCKy
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5551C606D0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 16:18:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EDA6B416E0;
 Tue, 29 Dec 2026 16:18:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF9231F000D9;
 Tue, 29 Dec 2026 16:18:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798561097;
 bh=pNk5kOXi7GmA3NbRd9iQ0yrMZST4sC66zLlr8grBS6Q=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=DH7ZVCKykD4vDtwCdtSw7DXRh8KP8oR2cl856eZy8idvEHvU6L68oQyzaJ0Surzb9
 QmW4IH+Cy/wM+UrodRiTgx9R/V5Z2/ukwIAdjWsGuZOkh+GVVBA2SuTofD6wZKGptS
 a2YS4jMoVKDA8upJYqJ+W2SrBGpm2Bn08S1YSE8HNY3/PmUZBWv7UiUqGSzLIlZ5KL
 lz5Bu/a82hZHrN2e0zAPfQaRENuGdBuMI5Xs2/zWkL+6ckhSxl3B3Qmwn9krlpluGK
 igS0NIGf3/0zEEzttUq6a5PBlWlf3JnpR2/IjSDtszv/JmHrZh4XbDkvY/LuEXF6V0
 C3cFPMpguX3uw==
Message-ID: <sashiko-outbox-291761@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next] igc: enable 100Mbps link in D3 if partner is
 not 10Mbps-capable
To: "Dima Ruinskiy" <dima.ruinskiy@intel.com>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261229160757.1146914-1-dima.ruinskiy@intel.com>
References: <20261229160757.1146914-1-dima.ruinskiy@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 16:18:17 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] igc: igc_phy_supports_10mbps() called before rtnl_lock() in
  __igc_shutdown()
--

commit 1470485e23e430c0f28ebd24a24aa6fe99d35f0f
Author: Dima Ruinskiy <dima.ruinskiy@intel.com>

igc: enable 100Mbps link in D3 if partner is not 10Mbps-capable

This commit queries whether both ends of the link support 10 Mbps during
__igc_shutdown() and clears IGC_I225_PHPM_DIS_100_D3 when they do not so
Wake-on-LAN can establish a 100 Mbps link in D3.

Link: https://lists.osuosl.org/pipermail/intel-wired-lan/Week-of-Mon-202610=
12/057767.html
Link: https://lists.osuosl.org/pipermail/intel-wired-lan/Week-of-Mon-202612=
21/060219.html

> diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethe=
rnet/intel/igc/igc_main.c
> index 53f76aedc1333..1566e36c8151d 100644
> --- a/drivers/net/ethernet/intel/igc/igc_main.c
> +++ b/drivers/net/ethernet/intel/igc/igc_main.c

[ ... ]

> @@ -7478,7 +7494,12 @@ static int __igc_shutdown(struct pci_dev *pdev, bo=
ol *enable_wake,
>  	u32 wufc =3D runtime ? IGC_WUFC_LNKC : adapter->wol;
>  	struct igc_hw *hw =3D &adapter->hw;
>  	u32 ctrl, rctl, status;
> -	bool wake;
> +	bool wake, supports_10m;
> +
> +	/* Check if both ends of the link support 10 Mbps mode.
> +	 * Needs to be done before possible PHY reset in __igc_close().
> +	 */
> +	supports_10m =3D igc_phy_supports_10mbps(hw);
> =20
>  	rtnl_lock();
>  	netif_device_detach(netdev);

[Severity: Medium]
Can igc_phy_supports_10mbps() race with concurrent RTNL-protected resets
here?

igc_phy_supports_10mbps() does four separate MDIO reads, each acquiring
IGC_SWFW_PHY0_SM on its own.  Because it runs before rtnl_lock(),
igc_reset_task() on system_wq can run igc_reset_hw_base() concurrently,
writing IGC_CTRL_RST without holding IGC_SWFW_PHY0_SM:

CPU0                              CPU1 (system_wq)
__igc_shutdown()                  igc_reset_task()
  igc_phy_supports_10mbps()         rtnl_lock()
    read_reg(PHY_STATUS)            ... -> igc_reset_hw_base()
                                      wr32(IGC_CTRL, ctrl | IGC_CTRL_RST)
    read_reg(PHY_AUTONEG_ADV)       rtnl_unlock()
      <-- races with global reset
  rtnl_lock()

This can disrupt the MDIO reads or yield a stale autonegotiation result,
causing igc_configure_low_power_link_up() to misprogram
IGC_I225_PHPM_DIS_100_D3.

Moving igc_phy_supports_10mbps() inside rtnl_lock() after
netif_device_detach() and before __igc_close() still queries the PHY before
any reset in __igc_close() while serializing against RTNL paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229160757.1146=
914-1-dima.ruinskiy@intel.com?part=3D1
