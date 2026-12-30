Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6EDA606A683
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 08:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=swaFNMVE;
	dkim=pass (2048-bit key, unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=dG6bIVpC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BF82A80881;
	Wed, 30 Dec 2026 08:34:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X_Ly6yPsr5Tz; Wed, 30 Dec 2026 08:34:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0CDB580879
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798619653;
	b=tHxfbEMD399gD652ona6m+wxkVIAr0D44PU/L6UNUqdJml5ABE2+6rUOLjRIFR5j9/7V
	 TJlOkIzL0ahABpoYSODmBuSRhDhUg52Sh3t28RRTvzpO7tTTX6ZJZ3mqqiwCE8m0NFtz3
	 lvRpaDwi8Lsjf7mWjIoN6iCwG/75YD03gUvO0QssrztzXdPXRMpo2dzdSoF2yc+YpdBx4
	 pz9KUVQIgrZi8/Jml35k9yFv0YkFQKroPE0rDJ2os75fgzt6ebVvony2TZ8WktddQXKTJ
	 AZcrdpDiCExiS+Gph502C5x8JAhpNS5YFNQba8n+nF+X6jtvwA5u8ixQTZ3++A7XyfQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798619653;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:DKIM-Signature:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=iHQjdXzOetUJFoYd8Y4rXfPn7sys4HxgnXKpIQ9RqMg=;
	b=UZkIdYA1Qdlb/lMDAUypgzm4gcTzTuyOAkYQCfr29DdA/ehAb8o0M2HwF7vuyF7gk6t/
	 hSOJUCTOtsS+4BUJdTGiWG+qX1HT1uMqx+aYcV+jQ94eZjMY1oJHtvP/TyFOVhv98QpCA
	 cw2vWW8qsPLjg353JrOaRe9RHas7VduzbfeBu/9qkE8aWo+0Y6HQM4zIDV/MW0HC9y/8F
	 kxSHDJe45zXMRW7M+oybWNaDSDB8faDkRKWZqLfi/RucmgHwPXOdIC1drIkPCPsvNUTCE
	 75268OzUE2Cr6PREEasw4jBjzw9WzCBwe3L4NF9Vap7QuQjKaA8iNaUy1K4J6A6wdOg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798619653;
	bh=iHQjdXzOetUJFoYd8Y4rXfPn7sys4HxgnXKpIQ9RqMg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=swaFNMVEskSRBIMwrzaKF5tS+mtdhWfk91WLBOnY/aNW+VIDK1ezd70HiqZF0wC3/
	 qBn69YAOgAiP8WVtrfAKk+beqh16+sqOkMptUBDN5PLGCkS+ySBWJrVOS9ipFfViP9
	 TGr5/R3uLjRkTDZxBxu/R3HBSH3dCnutgQXLHUNS5BskFwukc5LzjxFWqYslKN4wup
	 Sg6Dfq9HyT0QI7tf4UFSFb2PlSo2+eD2bQ3UUwADTZsuX9FAabxahGC8QdK9g4fcqB
	 fIpbK533zxxL2jUB+9/P5CZkxQJYLCWkp3ccAFay27DT2C247PCAszZuxOJOry6fC2
	 Q3NPOB1+u18OQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0CDB580879;
	Wed, 30 Dec 2026 08:34:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6D5131A6
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 08:34:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5F23A403A8
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 08:34:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id txFdnCxPxetO for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 08:34:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7180E4039C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=141.14.17.11
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=141.14.17.11;
 helo=mx3.molgen.mpg.de; envelope-from=pmenzel@molgen.mpg.de;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de
 header.a=rsa-sha256 header.s=20260906 header.b=dG6bIVpC
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7180E4039C
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 08:34:06 +0000 (UTC)
Received: from [192.168.0.21] (ip-095-090-245-133.vkd79.pools.vodafone-ip.de
 [95.90.245.133])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 9CA914C4DE3C4F;
 Wed, 30 Dec 2026 09:33:44 +0100 (CET)
Message-ID: <92998427-6c14-4dea-90c8-261bbee22b3d@molgen.mpg.de>
Date: Wed, 30 Dec 2026 09:33:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v2] igc: enable 100Mbps link in D3 if partner is
 not 10Mbps-capable
To: Dima Ruinskiy <dima.ruinskiy@intel.com>
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com,
 Michael Serajnik <dev@mser.at>, Andy Staples <andy.staples@live.com>
References: <20261230074104.1191843-1-dima.ruinskiy@intel.com>
Content-Language: en-US
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20261230074104.1191843-1-dima.ruinskiy@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de;
 s=20260906; t=1798619625; 
 h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding;
 bh=iHQjdXzOetUJFoYd8Y4rXfPn7sys4HxgnXKpIQ9RqMg=; 
 b=dG6bIVpC9iOaiCfnujN6Hca04QNaYlr7EhMKibxWr2A/IQNxOk63B6dhLfkcZBCztjQIc5x1OgUV
 8oW7htO/stSsBbGIywDo8eT0HJ1mQOh//T5AV1lESzDmv1XgSk8/zMAOL2GJYHu09wVTL2MwZ86r47
 wT7qS3HGxorYFC12X37o1PAq0qL11dTcNXIryVuH6zf4iw8U11gPehE0pN2+4uufJFgQPhequy6Wnt
 Yeq7y9IW8AwRD0vc1EfYKmSESpEfvXiNN+AkFJKdfmLnAGU/h4CKfJWMEpjJ5ojjFfXKOEqXqQ9nsq
 LJ69/NZOY1aeOwVCxRlk+uthvLbdX17w==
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear Dima,


Thank you for the patch. I only comment on things, that Sashiko AI has 
not already raised.

Am 30.12.26 um 08:41 schrieb Dima Ruinskiy:
> By default, I225/I226 disables all speeds but 10 Mbps when in D3, to
> minimize power consumption. However, some modern switches dropped support
> for 10 Mbps. With these switches, link is not established in D3, leading
> to Wake-on-LAN failures.

It’d be great if you went into more detail regarding the power consumption.

Intel’s I225/I226 datasheet, rev. 2.6 lists in sections 4.3 and 4.4:

│ Link in D3cold │ I225, 3 m / 25 °C │ I225, 100 m / 55 °C │ I226, 3 m / 
25 °C │ I226, 100 m / 55 °C │
├────────────────┼───────────────────┼─────────────────────┼───────────────────┼─────────────────────┤ 

│ 10M            │            345 mW │              363 mW │ 
255 mW │              305 mW │
├────────────────┼───────────────────┼─────────────────────┼───────────────────┼─────────────────────┤ 

│ 100M           │            378 mW │              403 mW │        not 
listed │          not listed │
├────────────────┼───────────────────┼─────────────────────┼───────────────────┼─────────────────────┤ 

│ 100M with EEE  │        not listed │          not listed │ 
220 mW │              270 mW │

So it might make sense to unconditionally leave 100 Mbps with EEE enabled.

> Query PHY 10 Mbps support of the device and the link partner during the
> suspend flow. Clear the "disable 100M in D3" bit if 10 Mbps is not
> supported on the link. With this approach, the link always converges
> to the lowest speed supported by the partner.

This is incorrect, if the partner only supports speed other than 10 Mbps 
and 100 Mbps.

> Reported-by: Michael Serajnik <dev@mser.at>
> Link: https://lists.osuosl.org/pipermail/intel-wired-lan/Week-of-Mon-20261012/057767.html
> Suggested-by: Andy Staples <andy.staples@live.com>
> Link: https://lists.osuosl.org/pipermail/intel-wired-lan/Week-of-Mon-20261221/060219.html
> Signed-off-by: Dima Ruinskiy <dima.ruinskiy@intel.com>

It’d be great if you collected Tested-by tags including the test 
environment.

> ---
> Change log
> v1->v2:
> 	Move 10mbps check behind rtnl_lock to serialize with reset_task
> ---
>   drivers/net/ethernet/intel/igc/igc_defines.h |  5 +++
>   drivers/net/ethernet/intel/igc/igc_main.c    | 29 ++++++++++++++--
>   drivers/net/ethernet/intel/igc/igc_phy.c     | 36 ++++++++++++++++++++
>   drivers/net/ethernet/intel/igc/igc_phy.h     |  1 +
>   4 files changed, 68 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/net/ethernet/intel/igc/igc_defines.h b/drivers/net/ethernet/intel/igc/igc_defines.h
> index 369aaccbd24e..480892807e9b 100644
> --- a/drivers/net/ethernet/intel/igc/igc_defines.h
> +++ b/drivers/net/ethernet/intel/igc/igc_defines.h
> @@ -742,4 +742,9 @@
>   #define IGC_LTRMAXV_LSNP_REQ		0x00008000 /* LTR Snoop Requirement */
>   #define IGC_LTRMAXV_SCALE_SHIFT		10
>   
> +/* PHY power management defines */
> +#define IGC_I225_PHPM_DIS_1000_D3	BIT(3)
> +#define IGC_I225_PHPM_DIS_100_D3	BIT(9)
> +#define IGC_I225_PHPM_DIS_2500_D3	BIT(12)
> +
>   #endif /* _IGC_DEFINES_H_ */
> diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
> index e36d6761a0be..d0ad9ea2fb4b 100644
> --- a/drivers/net/ethernet/intel/igc/igc_main.c
> +++ b/drivers/net/ethernet/intel/igc/igc_main.c
> @@ -7534,6 +7534,22 @@ static void igc_remove(struct pci_dev *pdev)
>   	pci_disable_device(pdev);
>   }
>   
> +static void igc_configure_low_power_link_up(struct igc_hw *hw,
> +					    bool disable_100m)
> +{
> +	u32 phpm;
> +
> +	phpm = rd32(IGC_I225_PHPM);
> +	phpm |= IGC_I225_PHPM_DIS_1000_D3 | IGC_I225_PHPM_DIS_2500_D3;
> +
> +	if (disable_100m)
> +		phpm |= IGC_I225_PHPM_DIS_100_D3;
> +	else
> +		phpm &= ~IGC_I225_PHPM_DIS_100_D3;
> +
> +	wr32(IGC_I225_PHPM, phpm);
> +}
> +
>   static int __igc_shutdown(struct pci_dev *pdev, bool *enable_wake,
>   			  bool runtime)
>   {
> @@ -7542,11 +7558,16 @@ static int __igc_shutdown(struct pci_dev *pdev, bool *enable_wake,
>   	u32 wufc = runtime ? IGC_WUFC_LNKC : adapter->wol;
>   	struct igc_hw *hw = &adapter->hw;
>   	u32 ctrl, rctl, status;
> -	bool wake;
> +	bool wake, supports_10m;
>   
>   	rtnl_lock();
>   	netif_device_detach(netdev);
>   
> +	/* Check if both ends of the link support 10 Mbps mode.
> +	 * Needs to be done before possible PHY reset in __igc_close().
> +	 */
> +	supports_10m = igc_phy_supports_10mbps(hw);
> +

Guard with `if (wufc || adapter->en_mng_pt)` to avoid unnecessary 
register reads, if WoL is disabled?

>   	if (netif_running(netdev))
>   		__igc_close(netdev, true);
>   
> @@ -7585,10 +7606,12 @@ static int __igc_shutdown(struct pci_dev *pdev, bool *enable_wake,
>   	}
>   
>   	wake = wufc || adapter->en_mng_pt;
> -	if (!wake)
> +	if (!wake) {
>   		igc_power_down_phy_copper_base(&adapter->hw);
> -	else
> +	} else {
>   		igc_power_up_link(adapter);
> +		igc_configure_low_power_link_up(hw, supports_10m);
> +	}
>   
>   	if (enable_wake)
>   		*enable_wake = wake;
> diff --git a/drivers/net/ethernet/intel/igc/igc_phy.c b/drivers/net/ethernet/intel/igc/igc_phy.c
> index b758a7e0f013..ed1796594790 100644
> --- a/drivers/net/ethernet/intel/igc/igc_phy.c
> +++ b/drivers/net/ethernet/intel/igc/igc_phy.c
> @@ -99,6 +99,42 @@ s32 igc_phy_has_link(struct igc_hw *hw, u32 iterations,
>   	return ret_val;
>   }
>   
> +/**
> + * igc_phy_supports_10mbps - Check for a common advertised 10 Mbps mode
> + * @hw: pointer to the HW structure
> + *
> + * Return: true if both ends advertise a common 10 Mbps mode, false if
> + * they do not, or if it cannot be determined, e.g., due to autoneg not
> + * being complete, or any register read failure.
> + */
> +bool igc_phy_supports_10mbps(struct igc_hw *hw)
> +{
> +	u16 status, aneg_adv, lp_ability;
> +	s32 ret_val;
> +
> +	ret_val = hw->phy.ops.read_reg(hw, PHY_STATUS, &status);
> +	if (ret_val)
> +		return false;
> +
> +	ret_val = hw->phy.ops.read_reg(hw, PHY_STATUS, &status);
> +	if (ret_val)
> +		return false;
> +
> +	if (!(status & MII_SR_AUTONEG_COMPLETE))
> +		return false;
> +
> +	ret_val = hw->phy.ops.read_reg(hw, PHY_AUTONEG_ADV, &aneg_adv);
> +	if (ret_val)
> +		return false;
> +
> +	ret_val = hw->phy.ops.read_reg(hw, PHY_LP_ABILITY, &lp_ability);
> +	if (ret_val)
> +		return false;
> +
> +	return !!((aneg_adv & lp_ability) &
> +		 (NWAY_AR_10T_HD_CAPS | NWAY_AR_10T_FD_CAPS));
> +}
> +
>   /**
>    * igc_power_up_phy_copper - Restore copper link in case of PHY power down
>    * @hw: pointer to the HW structure
> diff --git a/drivers/net/ethernet/intel/igc/igc_phy.h b/drivers/net/ethernet/intel/igc/igc_phy.h
> index d37a89174826..9124ba6c66d4 100644
> --- a/drivers/net/ethernet/intel/igc/igc_phy.h
> +++ b/drivers/net/ethernet/intel/igc/igc_phy.h
> @@ -11,6 +11,7 @@ s32 igc_phy_hw_reset(struct igc_hw *hw);
>   s32 igc_get_phy_id(struct igc_hw *hw);
>   s32 igc_phy_has_link(struct igc_hw *hw, u32 iterations,
>   		     u32 usec_interval, bool *success);
> +bool igc_phy_supports_10mbps(struct igc_hw *hw);
>   void igc_check_downshift(struct igc_hw *hw);
>   s32 igc_setup_copper_link(struct igc_hw *hw);
>   void igc_power_up_phy_copper(struct igc_hw *hw);


Kind regards,

Paul


PS: Assisted by claude-opus-5.6.


[1]: 
https://atta.szlcsc.com/upload/public/pdf/source/20240715/8E8015B185BFE4DBAF571B7D1EB7FECE.pdf
