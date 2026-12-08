Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678A2606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 15:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=BCooVwK7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eGxd68gv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4856C6069B;
	Tue,  8 Dec 2026 15:36:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5mJEjiXTP0Xu; Tue,  8 Dec 2026 15:36:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 792E8606DB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796744164;
	b=mInZldi3G+axH/VehcFZxaQ7RnyoAg65iHTkQSBxiVurpTWRbTDTKSUQYeEVoyGOVtYy
	 984uId1YG5FNGZ2PSEe8SdNNi4njo80YOSV6LcsrF4GQ0bE/IEQHUDmA+LaLxzwTVO1Yw
	 mJkeADDi0BVcBqmr4X4QuHfR4QssKDyhyWwrjMeRHaMVI3/WsorgNVwLN5id+c70iS8SA
	 CMCCIN1jBBj/2IqCOvRsUhnj61GO1gsReMP/0/jTR6hrwdcVg4Kl9E4urv9cMb/jeH521
	 KLiy8b1uxtNG19V7lGwQT6DhXyNthD7vzis/P467BEFg6XODLUvQd1PhghPs6ppLUGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744164;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=Ep4E0oMksaAASs9MRVWorFL073hKDD4GA4WnHqm0TJ8=;
	b=r5DvzmNgBvzT2FIZ2cjv1OAia33GytRbmE4tqnGLpp0qxOho8aZSnFhC7sePSmwF1A+5
	 Vyh/CYksjDEIqih8tMBpnMzZmSJcZ3ZXXS9NIsdPmxCV0LhpiGhS210UBL02ypyoIF122
	 qk6oVuIy2mNK7fW3/cHiYI/zn6/0x2eILFhHeUt4MGjhw4Y8hrHnfHgQgz7DiFMB1Z49H
	 8DAC1Ee5O7O44Q73hVoQxfSpp4C/Z9+XBAtCJA9fQWfheWFFTuEb83kXf9j4isR3kjn/c
	 9E8ZHJ77YXHy1GaD6JMIiRI6acsC52fwO1cKxHBXv8UNBztiW3mC25WXqsk00rmvp8A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796744164;
	bh=Ep4E0oMksaAASs9MRVWorFL073hKDD4GA4WnHqm0TJ8=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=BCooVwK7vJA+EoSmyqvKpLtZQWovtPy7hMIYXtKw3QqjAbYwbrrEYAa/PPltGxJn3
	 m2hlJy8JToNXD6uB7DXprZZIUrX2O88DF2O5Aw9Dx9x91cm5xBjBleJVhXae6VwRkp
	 u1nM76iyTt0hRYEEm80TqiAzUwpPf5guo5Cki4WPGBkyCDgHNOR08WizFkm0TpJrJ/
	 imekDuqSshcitOILEBqNvrxn1XmvdTlsnotW8VzHpte6UsPHDUHNu99JyBXu/i8twh
	 6TZsOnqcAXWN6kdAUkpVfct1q2bhKegiHMXHvnKtTokgn2Sl5bnsVh7BRLKWM8LDEm
	 vj5eXSGZ0GmMg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 792E8606DB;
	Tue,  8 Dec 2026 15:36:04 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 35DEA317
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:36:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1BEA5405AE
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:36:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XU2DnSzKiZQu for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 15:36:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 15291400A9
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=eGxd68gv
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 15291400A9
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:36:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 324C46265D;
 Tue,  8 Dec 2026 15:36:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC3A21F0092B;
 Tue,  8 Dec 2026 15:35:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796744159;
 bh=Ep4E0oMksaAASs9MRVWorFL073hKDD4GA4WnHqm0TJ8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=eGxd68gv06ODzXRZMIFh8ymY/ZFePo8p/8NSIcCBXvDOHJRtzuwtPd2/D9XbuoCzZ
 gWFlmE7Z/WCvd7W3yRqv9kA2UBgMw7LTGccXV4ep5UsJQUfWvNKGFXmJcsc5l+Xsr8
 k6+2HjjT8LVzB39ZDDdepFb8JjitBMPxgkl04QNYbvqgJmvYZiNVp8tCrMFRUXpOac
 EA7PB+pbB6cvDRbNBeSVKa1AOGzIesBJLnZYN1LKKUEnjB7zIBTiJfVLkMkfIgAC24
 fls+sALFnlkxx1/SuUnHSArhytSNR/Rkn+sPBO/GIHhY2g2JQVO4uaRf+Ul2UESWim
 ID1BFOh8Zl+1w==
Message-ID: <sashiko-outbox-256913@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net] ice: skip PHY port command preparation on E830
To: "Milena Olech" <milena.olech@intel.com>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261208150553.89449-1-milena.olech@intel.com>
References: <20261208150553.89449-1-milena.olech@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:35:59 +0000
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ice: dead E830_ETH_GLTSYN_CMD and case in
  ice_ptp_tmr_cmd_to_port_reg()
--

commit 6bd6c7c823869a8f88ab25cf1fd306f605cbe5cc
Author: Milena Olech <milena.olech@intel.com>

ice: skip PHY port command preparation on E830

This commit makes ice_ptp_port_cmd() return 0 directly on E830 devices
instead of writing E830_ETH_GLTSYN_CMD to the PHY, and removes the unused
ice_ptp_port_cmd_e830() helper.

> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp_hw.c b/drivers/net/et=
hernet/intel/ice/ice_ptp_hw.c
> index de389c354b75e..55ed7f36f839b 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
> @@ -5262,23 +5262,6 @@ static void ice_ptp_write_direct_phc_time_e830(con=
st struct ice_hw *hw,
>  	wr32(hw, GLTSYN_TIME_H(tmr_idx), upper_32_bits(time));
>  }
> =20
> -/**
> - * ice_ptp_port_cmd_e830 - Prepare all external PHYs for a timer command
> - * @hw: pointer to HW struct
> - * @cmd: Command to be sent to the port
> - *
> - * Prepare the external PHYs connected to this device for a timer sync
> - * command.
> - *
> - * Return: 0 on success, negative error code when PHY write failed
> - */
> -static int ice_ptp_port_cmd_e830(struct ice_hw *hw, enum ice_ptp_tmr_cmd=
 cmd)
> -{
> -	u32 val =3D ice_ptp_tmr_cmd_to_port_reg(hw, cmd);
> -
> -	return ice_write_phy_reg_e810(hw, E830_ETH_GLTSYN_CMD, val);
> -}

[Severity: Low]
Should E830_ETH_GLTSYN_CMD and the ICE_MAC_E830 case in
ice_ptp_tmr_cmd_to_port_reg() also be removed?

With ice_ptp_port_cmd_e830() gone, E830_ETH_GLTSYN_CMD in
drivers/net/ethernet/intel/ice/ice_ptp_hw.h has no remaining users, and
the ICE_MAC_E830 case in ice_ptp_tmr_cmd_to_port_reg() is unreachable
dead code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208150553.8944=
9-1-milena.olech@intel.com?part=3D1
