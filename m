Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C27AF606A323
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 21:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=JCnaCLqs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0VOtpkI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9AF6981EF9;
	Thu, 17 Dec 2026 21:46:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 38HYtRJCriGt; Thu, 17 Dec 2026 21:46:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D7BB581F95
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797544006;
	b=jfCdNwkgC8m79TymHM8Di1dFw1j6cQ7z0lppNIWGwg3HGbJYEsLAO0ZtqQCOpSqpyJid
	 Mq8hCvrfVZyo/Jizy8hitiybqtlwYw9k+VXbeZzSv/ZC8LJD794u0xhnNTZkNOVXZ4lmX
	 P7rhUOH9LUArNheUOHLauI2UbstQXbzBb+Xc7TJhv6eSXHYfSIPWg6kwDDAoCPtPvcOMp
	 xzrnbhz5kW5X555QcvowsKR1PB2oa4p8YuQ9lCwTdCgrlK+Nc5hq9otn9P5CgcQsDJW2s
	 0Zlz6yJBeAtOhUv1b+i28EZNvL9gwODwxwjVUVmPfBl5TPkVoxrw0MwBKcX74z6B4Tw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797544006;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=jfmONL2pSuKnpCWwspwlwBu1C7GIYPO6m9OGoP6cLF0=;
	b=BaBNoFrYd7EGvLJhITaGFtk/9DymTZX6qFLrNL/cePthDCEVA91mwN6fjePrXIg2JmlW
	 3Al4TG6lSqZHOYGUhwzWNDsPFPZO1qN/F/68fGM5mqEvA6iOKoFS/qhu3Nqo7iIQogUjY
	 WDRMSPaklKXkk7eqCU8i0yc+/L4kptYu4c33bYj9WkCw1v+HJXub2GeX7BtAGRhu/i/Xf
	 DF8PuVbMUquelP8Ww7ik/HfXxy7rGjb/9kiIxqdSOAQeyS0HfPwuzj1r47D0txKKfeS12
	 ztMAKmpjOO31XBYWpE5qbu5FHsXMI1P8iBfSDrVUUiJ4C6mhQWCTRYREqtjVsRRunHw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797544006;
	bh=jfmONL2pSuKnpCWwspwlwBu1C7GIYPO6m9OGoP6cLF0=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=JCnaCLqsDsbgze11hEaRBpjZNbfrrC9hOdkqaolnkWW03/OGq9X0s/oBTvNB+0tF3
	 a/guP5+ZTpYf3Rf7q32sVlUVUHbjb0kMlAfq642k7tccCpLJBuKuzVbKGkc7SxWtW7
	 4ldE4wWDqWJ4Fguou+xg6sBEZdnDwnq8ZK2UwLbf/nL6bLKMckmCusgbqmxGBisvgT
	 Iin1/0rlDUMulLmq5zP57wtSb0MB7BcG4bhEJwq+B0UPFjV1cwKKYTYIv2bHgzcnk6
	 ASWDu+jIyHAyltKZ94Nq0Uu+wx3MMW6fJOvzszvb9S29963MBZEsWZE7WlC/Xt9eqy
	 Oh0ti32Km03Ag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D7BB581F95;
	Thu, 17 Dec 2026 21:46:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1FE63111
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:46:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 05AA0402AE
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:46:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YQlFqhQSzAuk for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 21:46:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2558640286
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=F0VOtpkI
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2558640286
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:46:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 34AF643442;
 Thu, 17 Dec 2026 21:46:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06EBA1F000D9;
 Thu, 17 Dec 2026 21:46:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797544003;
 bh=jfmONL2pSuKnpCWwspwlwBu1C7GIYPO6m9OGoP6cLF0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=F0VOtpkIRQ9j7M19efsSAIJzjKj3FFW4QhiYzRrXI9Qh1mb+isnZXX1VF3ljGMIIg
 1jpwQKxObUY3A5N6qKDawLWmXjlyI2//GwHrtqCS8LzRGl29b9vfMOI2/i5ovoN3kB
 AXTM72aK2kVJaIAwF1cMJdOl76Ik1UfLW1W/2cX440HCxPgWDZYhTGBuFgKD8zGxNi
 Cck9+4G9RnEUFus0E4s/pSZVd7cEky1y3ziQVhwYaFAEOcH0lAneLfWRhnTCWTOsMv
 CjjrvBmdWyIkLOKYC2GtxZC16UaCAH+o2sQgmcvQ8RVRR4grBeOyZMeaE2au1PP4Nf
 2oAT0q1zbZ2WQ==
Message-ID: <sashiko-outbox-276285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net] ixgbe: don't check FWSM.FW_VAL on X520-T2
To: "Han Gao" <gaohan@iscas.ac.cn>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261217-b4-ixgbe-fwsm-v1-1-b73c4a5096c9@iscas.ac.cn>
References: <20261217-b4-ixgbe-fwsm-v1-1-b73c4a5096c9@iscas.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:46:42 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ixgbe: single PCI ID quirk in ixgbe_check_fw_error() misses
  other MACs
--

commit 72d6107b74e2a332f60d7426ab9cef53bf9dd4c1
Author: Han Gao <gaohan@iscas.ac.cn>

ixgbe: don't check FWSM.FW_VAL on X520-T2

This commit skips the FWSM.FW_VAL check in ixgbe_check_fw_error() when
hw->device_id is IXGBE_DEV_ID_82599_T3_LOM so that X520-T2 cards without
manageability firmware stop logging periodic warnings.

> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c b/drivers/net/=
ethernet/intel/ixgbe/ixgbe_main.c
> index b9496f0bee131..d4c8cbde22572 100644
> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
> @@ -8610,15 +8610,21 @@ static int ixgbe_check_fw_api_mismatch(struct ixg=
be_adapter *adapter)
>  static bool ixgbe_check_fw_error(struct ixgbe_adapter *adapter)
>  {
>  	struct ixgbe_hw *hw =3D &adapter->hw;
> +	bool check_fw_val;
>  	u32 fwsm;
>  	int err;
> =20
>  	/* read fwsm.ext_err_ind register and log errors */
>  	fwsm =3D IXGBE_READ_REG(hw, IXGBE_FWSM(hw));
> =20
> -	/* skip if E610's FW is reloading, warning in that case may be misleadi=
ng */
> +	/* E610 FW clears FW_VAL while it reloads. The X520-T2 has no
> +	 * manageability firmware to set FW_VAL.
> +	 */
> +	check_fw_val =3D hw->mac.type !=3D ixgbe_mac_e610 &&
> +		       hw->device_id !=3D IXGBE_DEV_ID_82599_T3_LOM;
> +
>  	if (fwsm & IXGBE_FWSM_EXT_ERR_IND_MASK ||
> -	    (!(fwsm & IXGBE_FWSM_FW_VAL_BIT) && !(hw->mac.type =3D=3D ixgbe_mac=
_e610)))
> +	    (check_fw_val && !(fwsm & IXGBE_FWSM_FW_VAL_BIT)))
>  		e_dev_warn("Warning firmware error detected FWSM: 0x%08X\n",
>  			   fwsm);

[Severity: Low]
Should check_fw_val check MAC manageability capability and hardware state
instead of hardcoding IXGBE_DEV_ID_82599_T3_LOM?

Excluding one device ID leaves spurious FWSM warnings on ixgbe_mac_82598EB
adapters, which have no manageability firmware (ixgbe_mng_present() returns
false before reading IXGBE_FWSM(hw)), and on other non-SFI 82599 variants
without firmware or with IXGBE_FACTPS_MNGCG set in ixgbe_mng_enabled().

Conversely, IXGBE_DEV_ID_82599_T3_LOM is shared by retail X520-T2 cards and
82599 T3 LOM boards, so matching only hw->device_id suppresses FW_VAL
warnings on any 0x151c board that does run manageability firmware.

Gating check_fw_val on MAC capability (excluding ixgbe_mac_82598EB) and
hardware or EEPROM state, such as IXGBE_FACTPS_MNGCG or cached firmware
presence, would handle all of these without a per-device-ID denylist.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-b4-ixgbe-f=
wsm-v1-1-b73c4a5096c9@iscas.ac.cn?part=3D1
