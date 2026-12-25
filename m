Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 577D0606A324
	for <intel-wired-lan@archiver.kernel.org>; Fri, 25 Dec 2026 06:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=NAH3cavG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIFn/wVo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 31214605E0;
	Fri, 25 Dec 2026 06:58:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XlZ_J0qCNGmd; Fri, 25 Dec 2026 06:58:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 32F3660601
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798181897;
	b=c1PHWMmuk3hzc/oOCXjdTvxgZbRLplntBPb3zs85o5VcEJ3uOADWgGPn9TgVYxXEoQ+l
	 Og1sxukdfKRxRdgBvfqHZt1NekCNjyPw+3x3TV7bcO9892tbSe1kWyZ7fgfgZBrCE/ltD
	 d0f5Rz/jlvBvZeOuI7qJbX6/RHlSfB7+uAtkI5mM5n6teNmXZOk2UlxzLgaK4edHwyokR
	 Eg1vQYKPBFSWTZCgDR6R550yoTXacVBjHIhgykhWhnkD6ZOawbsH3L7rq4vKDlvPZy0xN
	 bc/LEaNOrVldTCMWB+rjjdADGCY9gJcQvwcqpO2b73iaQ19xupQFvA1dEUj3Ra638WQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798181897;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=rQWpRuT3mBbJmDpGt2cUhA6gc3/uD+1D4HTcbiuD1YM=;
	b=QZZFlxFqaD1hLRzgXB5RhdxXHK5fR1Xe20+gYDYXU+LQ9oM2FiiRRgGzinb2kw2oKpEU
	 agkIDhktPIXX2jgNrrs66c1puarA9Dhl1a4RZX/y2PwQ4k/fZtl7GSa3feiDRxdRYuleS
	 Dzkx0epEiBfu/wiW70XlrGquCqJ8Wss95k1Ti/X8XjivFh3lPIRjiwzODFHmI614ph8Nn
	 1UL2h9x08DFr1ThjBarJdiyfsl52S9MYYPgWMNLzDRLt1Daga9+bj0ZQB/oJZA54iQaXo
	 j6VqzS1m3g+LHr2FUmlBAcoRgwS75/TuSDRvZz7VCkrxMvzCQ5SSfZKxuptVhPBsr4g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798181897;
	bh=rQWpRuT3mBbJmDpGt2cUhA6gc3/uD+1D4HTcbiuD1YM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NAH3cavGb3FyC8dOUQ7/y9fssj8QTM+y+yS8ONI+mnEPULnk6k/DCYNU2LW69oOuu
	 EI+u65y/0dRTqjFh4cfdYENd+xCf98cukCmjovo529qzsqWmvVRDGAu+4zv0i4Lq1d
	 e3yxlbV5l89vRek2AZ0449So3S1wVjg4eTKWdbYA4UZGtTx/pYy3biumzbgGVa6cP0
	 4YQEGppk/ebJc4NIGEowBhFyIEaDaSlBkscvTzLAWrI0IXb4lOwcxVc8TSvesHztzE
	 wXp13n+C5tZZlCYZ+W3ngvmcEB7yQ+vndt8KPBDs4koptFAujZf2sZ7x8sQPJretec
	 WwfT+WiyWDa3g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 32F3660601;
	Fri, 25 Dec 2026 06:58:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 47B6A3C4
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 06:58:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2D3A680E1F
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 06:58:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id StbxKLsG07tC for <intel-wired-lan@lists.osuosl.org>;
 Fri, 25 Dec 2026 06:58:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org F40A880DA2
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=XIFn/wVo
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F40A880DA2
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 06:58:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3256B600F3;
 Fri, 25 Dec 2026 06:58:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E1491F000D9;
 Fri, 25 Dec 2026 06:58:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798181891;
 bh=rQWpRuT3mBbJmDpGt2cUhA6gc3/uD+1D4HTcbiuD1YM=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=XIFn/wVoF8det+F8k9ipAiuw2E6x18L2+K3BhEGpOajJ9zp4zM24KUrKbGIHgazeD
 dcgDElCzaiCh1nD4F7xHoUiIUeTOi2M3R31HOJ45pjnMBCK9bU6Cv3LNPR/2KeDT3j
 1AT2N0HqY7SlSB8zCXy6wX0UA6xk1a5GyhFPKXzH99onofQIXEvtOYRkeyCqsH8xCV
 Dkm5YQ4jiPxUUFsuMVtxeRZ9lRz0ualbh6GTo3+l1Szw/xlh1tVJDHYxbQ3z5cxPm/
 d/jRCmvnQeg5nxxO1juwXuLqqGz6VnIrvHSC3Uyjntx5oqGnOYgLpB2IIsbJEY6GXr
 BEvtiHCUNFcjQ==
Subject: Re: [PATCH net v3] ice: handle 200G PHY types in media type and PHY
 type dump
From: netdev-bot+sashiko@kernel.org
To: alexguo1023@gmail.com
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, aleksandr.loktionov@intel.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Fri, 25 Dec 2026 06:58:10 +0000
Message-ID: <179818189086.179043.16583790172317675141@kernel.org>
In-Reply-To: <179800897210.3075337.13439309658448023989@gmail.com>
References: <179800897210.3075337.13439309658448023989@gmail.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete: advertised modes that include 200G still
  cannot be set on a 200G link.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  ice_set_link_ksettings() can release the ICE_CFG_BUSY bit lock while…
- [Medium] This problem wasn't introduced by this patch, but
  ice_aq_get_link_info() updates pi->phy.link_info and…

--

ice: handle 200G PHY types in media type and PHY type dump

This commit adds the 200G phy_type_high values to ice_get_media_type() so
that E830 200G links no longer report ICE_MEDIA_UNKNOWN. It also adds the
200G names to ice_link_mode_str_high[] so that ice_dump_phy_type() does not
read past the end of that array.

> diff --git a/drivers/net/ethernet/intel/ice/ice_common.c b/drivers/net/ethernet/intel/ice/ice_common.c
> index 90e01eb49ea21..f49197a3b7ba8 100644
> --- a/drivers/net/ethernet/intel/ice/ice_common.c
> +++ b/drivers/net/ethernet/intel/ice/ice_common.c

[ ... ]

> @@ -605,14 +613,23 @@ static enum ice_media_type ice_get_media_type(struct ice_port_info *pi)
>  		switch (hw_link_info->phy_type_high) {
>  		case ICE_PHY_TYPE_HIGH_100G_AUI2:
>  		case ICE_PHY_TYPE_HIGH_100G_CAUI2:
> +		case ICE_PHY_TYPE_HIGH_200G_AUI4:
>  			if (ice_is_media_cage_present(pi))
>  				return ICE_MEDIA_DA;

[Severity: Medium]
This is a pre-existing issue, but can concurrent link info refreshes leave
pi->phy.media_type wrong here?

ice_aq_get_link_info() in ice_common.c stores the firmware response into the
shared port structure one field at a time without a lock, and
ice_get_media_type() then reads those shared fields back:

	li->phy_type_low = le64_to_cpu(link_data.phy_type_low);
	li->phy_type_high = le64_to_cpu(link_data.phy_type_high);
	*hw_media_type = ice_get_media_type(pi);
	li->link_info = link_data.link_info;

The service task reaches this through ice_link_event() without RTNL, while
ice_set_link_ksettings() and ice_open_internal() reach it from their own
contexts.

If a link changes from a phy_type_low mode to a 200G mode, could the stores
from an older and a newer response interleave like this?

CPU1 (older response)            CPU2 (newer response)
                                 li->phy_type_low = 0
li->phy_type_low = X
li->phy_type_high = 0
                                 li->phy_type_high = Y

Both fields are then non-zero and ice_get_media_type() returns
ICE_MEDIA_UNKNOWN. With the link up, ice_set_link_ksettings() would return
-EOPNOTSUPP until the next refresh corrects the value.

The new ICE_PHY_TYPE_HIGH_200G_AUI4 case also calls
ice_is_media_cage_present(), which sends a sleeping admin queue command
between the phy_type stores and the media_type store. That widens the window
for this PHY type, as already happens for 100G AUI2 and CAUI2.

Would it be better to derive the media type from the local link_data and
publish the result under a lock?

>  			fallthrough;
>  		case ICE_PHY_TYPE_HIGH_100GBASE_KR2_PAM4:
> +		case ICE_PHY_TYPE_HIGH_200G_KR4_PAM4:
>  			return ICE_MEDIA_BACKPLANE;
>  		case ICE_PHY_TYPE_HIGH_100G_CAUI2_AOC_ACC:
>  		case ICE_PHY_TYPE_HIGH_100G_AUI2_AOC_ACC:
> +		case ICE_PHY_TYPE_HIGH_200G_SR4:
> +		case ICE_PHY_TYPE_HIGH_200G_FR4:
> +		case ICE_PHY_TYPE_HIGH_200G_LR4:
> +		case ICE_PHY_TYPE_HIGH_200G_DR4:
> +		case ICE_PHY_TYPE_HIGH_200G_AUI4_AOC_ACC:
>  			return ICE_MEDIA_FIBER;

[Severity: High]
Is this enough to make advertised modes that include 200G settable? The
commit message says:

    ice_set_link_ksettings() returns -EOPNOTSUPP while the link is
    up, so the speed and advertised modes cannot be changed.

These new cases let an up 200G link pass the media_type check in
ice_set_link_ksettings(), but ice_speed_to_aq_link() in ice_ethtool.c still
has no SPEED_200000 case:

	case SPEED_100000:
		aq_speed = ICE_AQ_LINK_SPEED_100GB;
		break;
	default:
		aq_speed = ICE_AQ_LINK_SPEED_UNKNOWN;
		break;

ice_adv_lnk_speed_maps[] does have a 200000 entry, so
ice_ksettings_find_adv_link_speed() turns it into ICE_AQ_LINK_SPEED_UNKNOWN,
BIT(15), instead of ICE_AQ_LINK_SPEED_200GB, BIT(11). ice_update_phy_type()
then never selects a 200G PHY type.

On an up 200G link, doesn't that give the following results?

- Advertising only 200G modes still fails with -EOPNOTSUPP, because
  phy_type_low and phy_type_high are both 0. link_info.req_speeds has already
  been overwritten with BIT(15) at that point, so ethtool then reports no
  advertised speed modes.

- Advertising 200G plus a lower speed supported by the media, such as 100G,
  returns success. However, it takes the carrier down and calls
  ice_aq_set_phy_cfg() with all of the 200G PHY types removed.

- Advertising only 100G now succeeds, but no later ethtool request can select
  200G again.

In the two successful cases the mask without the 200G bit is also saved:

	pi->phy.curr_user_speed_req = adv_link_speed;

ice_phy_cfg() in ice_main.c later rebuilds the PHY types from that value, so
200G stays excluded across later PHY reconfiguration.

Before this patch the media_type check rejected all of these requests while
the link was up.

Should ice_speed_to_aq_link() also gain this case?

	case SPEED_200000:
		aq_speed = ICE_AQ_LINK_SPEED_200GB;
		break;

> +		case ICE_PHY_TYPE_HIGH_200G_CR4_PAM4:
> +			return ICE_MEDIA_DA;

[Severity: High]
This isn't a bug introduced by this patch, but can ice_set_link_ksettings()
in ice_ethtool.c release ICE_CFG_BUSY while another context holds it? With
the media types added here, up 200G links now get past the media_type check
and can reach the error paths below.

Several failures jump to done before the bit is acquired: a failing
ice_aq_get_phy_caps(), an unsupported advertised mode, and a mismatch in the
base settings. The acquisition timeout does the same when another context is
known to own the bit:

	while (test_and_set_bit(ICE_CFG_BUSY, pf->state)) {
		timeout--;
		if (!timeout) {
			err = -EBUSY;
			goto done;
		}
	...
done:
	kfree(phy_caps);
	clear_bit(ICE_CFG_BUSY, pf->state);

ice_ptp_update_cached_phctime() in ice_ptp.c relies only on this bit while it
walks vsi->rx_rings[], and it does not hold rcu_read_lock().

Could this sequence lead to a use-after-free write or a NULL pointer
dereference of a ring?

PTP kworker
ice_ptp_update_cached_phctime()
    test_and_set_bit(ICE_CFG_BUSY)
    starts walking vsi->rx_rings[]

ethtool, unsupported link mode
ice_set_link_ksettings()
    goto done
    clear_bit(ICE_CFG_BUSY)

ethtool, channel change
ice_set_channels()->ice_vsi_recfg_qs()
    test_and_set_bit(ICE_CFG_BUSY)
    ice_vsi_rebuild()->ice_vsi_decfg()
        ice_vsi_clear_rings()
            kfree_rcu(vsi->rx_rings[i], rcu)

PTP kworker resumes
    WRITE_ONCE(vsi->rx_rings[j]->cached_phctime, systime)

Could the failures where the bit is not owned jump to a label that only frees
phy_caps? Replacing the bit with a real mutex would be preferable in the
longer term.

>  		}
>  	}
>  	return ICE_MEDIA_UNKNOWN;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179800897210.3075337.13439309658448023989%40gmail.com
