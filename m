Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BFFB606A31F
	for <intel-wired-lan@archiver.kernel.org>; Fri,  1 Jan 2027 09:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=KaSdr4h8;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ColyHt48
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6043C40759;
	Fri,  1 Jan 2027 09:27:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J_tfaxmTaRk6; Fri,  1 Jan 2027 09:27:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8F8DB40782
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798795656;
	b=FdeJigUK0Y2pBWEoWxW2znHvxa1v0v8E0gmHEhtxlndl84c12ZwbWfL2+WH8xYhoTR4t
	 Hi0O3EdUGwH/5tvNE121RBWy7hMBwaDGAK6ik9d3+tn8kvTk9HTfWp15slIgHmNF0EowP
	 0rETNw6fqGyZLBtGlUjUElN+kQUTg2GIixgBaDnpV19s/wuX57au9iRLuglqi6ssJywvC
	 AqEr/x6tMw7JSq3y9SV+oqJ2LToF4LzNMIV9TBAHjgCRWzfNH/K8OyXthYSeGfHjyjs8e
	 6upBTp2qaf45QiscYs0pNuEZ9SAqm6HtgynBxXqnwSo4z99NC+vjqwH4KtdCY7KElEw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798795656;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=T9zNYAQVmpCYzisWdxYzyVnFU5lC04VvDVV+j/KaoEM=;
	b=mqlr8C5g+L5/hGFCeYzPEbdga9/jBy3PQfZNHYxIwrWxyLTuP4Uk8cpIQAb/wL4HNAGZ
	 qbzdHbY6xLmAB7yGzygxlIxxubBivIynHnSZ/tibpF4UOIwMftVdkjnhldjGEEdoF1pxy
	 GPk7EVroiTSmNq9r+kUJ/cMEqwt2puGZwqhReALrRFhpFc8mLYO/e8PPWHpKSloWIld1Y
	 9nbNtih3MBXyL0DX30ErIOsCWy+sXVlgz01jAqogwb+wn4Ela/O0FN7xKaMA07P6sbVN8
	 fr+dqnCC3hKed45Anh0UX32WflpYQdhg2e6KXdleSG+kEyXQT6l4lmc3iitTgfqO7+w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798795656;
	bh=T9zNYAQVmpCYzisWdxYzyVnFU5lC04VvDVV+j/KaoEM=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=KaSdr4h8Xw78mJDo8JgSxtXCgxa68VGlzkiW5c6DYWhvpWnJ9hlv2T7FVPJobMmgv
	 +ts0kiUpGgMi1pnFN3u+IWWMc025rWku3abjlFNfI2ObDiPDtP9UpkGzwZuLCWovez
	 6ylKmxo+l35EizitqG9CqmcIvHQb7s6EVraTAm1XxbPKevmUbnfSRPsATzYfk4/7C8
	 6aFC2JxBY8xDRcuubLTAL+SoFFb8nUoZAtht3Fkis7x1yTenAEnPON+g1v/pAe5+Xw
	 u6Ha1w6+Cd1i7vM2Tsn3cyj93K2rfvEJAf9wnan3wQWjhO1sgDmqcqBBeR5iFFJASl
	 rFxHPLhiVwMLQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8F8DB40782;
	Fri,  1 Jan 2027 09:27:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 26CF9106
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 09:27:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1861780B33
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 09:27:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vKK8sA4otbE5 for <intel-wired-lan@lists.osuosl.org>;
 Fri,  1 Jan 2027 09:27:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2728F807DC
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ColyHt48
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2728F807DC
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 09:27:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BC294409D6;
 Fri,  1 Jan 2027 09:27:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B7901F000C4;
 Fri,  1 Jan 2027 09:27:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798795652;
 bh=T9zNYAQVmpCYzisWdxYzyVnFU5lC04VvDVV+j/KaoEM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ColyHt48Rdi2qtqCfONXJ8+P51OXKpGs9++MPFarB2UeZhCSWPgQ8nP1oEpWoRVHx
 H3HsSy4SGz2vvNvMCCnWWWIypG7juYdFIVzO4eBIlO2LjWJaN2EtPP4iRTsv6QXKbF
 8GGSpvZbfIXZwJSWk4GkMmmWnibMlX8XRdFY5QQf2JO3G65ZtsF8fmUqYZ+44/7uxZ
 w5QuVqbuU/wl+lb6nyA2mf6Gqe8V5LDLwo9Jfddkz6GS1YzM7L1k75lzn3/1RFoMlH
 9ACgd3IfpycVyUAqq8YG+ZH6Hix6azpnAMEap1xDGz7GSB8lNP7jwzAjn0vcUbMKp+
 230LQuSwTYwuQ==
Message-ID: <sashiko-outbox-294632@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] i40e: validate DDP profile layout and section bounds
To: "Shirong Zhao" <shxzhaosr@163.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <179870920765.26450.771106125160111900@163.com>
References: <179870920765.26450.771106125160111900@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 09:27:32 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] i40e: 32-bit size_t overflow in i40e_ddp_is_pkg_hdr_valid()
  and nvm_cnt check
- [Low] i40e: 32-bit size_t wraparound on nvm_cnt + 1 in
  i40e_validate_profile()
--

commit 6cd89d5bcb09a334fdc776ea2f09eb2e28f01971
Author: Shirong Zhao <shxzhaosr@163.com>

i40e: validate DDP profile layout and section bounds

This patch adds bounds checking for DDP profile tables, section headers,
AQ data lengths, and MMIO section sizes, and changes the package header
size calculation to use size_t.

> diff --git a/drivers/net/ethernet/intel/i40e/i40e_common.c b/drivers/net/=
ethernet/intel/i40e/i40e_common.c
> index 026b35e5a0003..37eb5b7947d45 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_common.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_common.c

[ ... ]

> @@ -4928,12 +4944,42 @@ i40e_validate_profile(struct i40e_hw *hw, struct =
i40e_profile_segment *profile,
>  		return -ENODEV;
>  	}
> =20
> -	I40E_SECTION_TABLE(profile, sec_tbl);
> +	table_off +=3D (size_t)dev_cnt * sizeof(profile->device_table[0]);
> +	if (profile_size - table_off < sizeof(nvm_cnt)) {
> +		i40e_debug(hw, I40E_DEBUG_PACKAGE, "Invalid NVM table\n");
> +		return -EINVAL;
> +	}
> +	nvm_cnt =3D *(u32 *)((u8 *)profile + table_off);
> +	if ((size_t)nvm_cnt + 1 >
> +		(profile_size - table_off) / sizeof(u32)) {
> +		i40e_debug(hw, I40E_DEBUG_PACKAGE, "Invalid NVM table count\n");
> +		return -EINVAL;
> +	}
> +	sec_tbl_off =3D table_off + ((size_t)nvm_cnt + 1) * sizeof(u32);

[Severity: Low]
Can (size_t)nvm_cnt + 1 wrap around to 0 on 32-bit kernels when nvm_cnt
is U32_MAX?

CONFIG_I40E builds on 32-bit architectures where size_t is 32 bits wide.
When nvm_cnt is U32_MAX, the NVM table count check passes and
sec_tbl_off aliases table_off.

The following section_count check still rejects the profile with -EINVAL
because sec_tbl->section_count reads back U32_MAX, though with the wrong
debug message.  Comparing nvm_cnt >=3D (profile_size - table_off) /
sizeof(u32) avoids the wraparound.

[ ... ]

> diff --git a/drivers/net/ethernet/intel/i40e/i40e_ddp.c b/drivers/net/eth=
ernet/intel/i40e/i40e_ddp.c
> index daa9f2c42f700..8fe18d2333b71 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_ddp.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_ddp.c
> @@ -221,19 +221,12 @@ static bool i40e_ddp_is_pkg_hdr_valid(struct net_de=
vice *netdev,
>  				      size_t size_huge)
>  {
>  	u32 size =3D 0xFFFFFFFFU & size_huge;
> -	u32 pkg_hdr_size;
> +	size_t pkg_hdr_size;
>  	u32 segment;

[ ... ]

> @@ -243,8 +236,15 @@ static bool i40e_ddp_is_pkg_hdr_valid(struct net_dev=
ice *netdev,
>  		netdev_err(netdev, "Invalid DDP profile - size is too small.");
>  		return false;
>  	}
> +	if (pkg_hdr->version.major > 0) {
> +		struct i40e_ddp_version ver =3D pkg_hdr->version;
> +
> +		netdev_err(netdev, "Unsupported DDP profile version %u.%u.%u.%u",
> +			   ver.major, ver.minor, ver.update, ver.draft);
> +		return false;
> +	}
> =20
> -	pkg_hdr_size =3D sizeof(u32) * (pkg_hdr->segment_count + 2U);
> +	pkg_hdr_size =3D sizeof(u32) * ((size_t)pkg_hdr->segment_count + 2U);
>  	if (size < pkg_hdr_size) {
>  		netdev_err(netdev, "Invalid DDP profile - too many segments");
>  		return false;

[Severity: Medium]
Can sizeof(u32) * ((size_t)pkg_hdr->segment_count + 2U) still overflow
on 32-bit kernels?

Because size_t is 32 bits wide on 32-bit architectures, a large
segment_count wraps to a small value that passes the size < pkg_hdr_size
check.  The following loop over pkg_hdr->segment_offset[segment] then
reads past the end of the firmware buffer.

Using u64 arithmetic or comparing segment_count against
(size - sizeof(*pkg_hdr)) / sizeof(u32) avoids the 32-bit wraparound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179870920765.26450.=
771106125160111900@163.com?part=3D1
