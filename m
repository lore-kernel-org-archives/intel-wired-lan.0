Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9AD606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 16:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=0gPG0ltZ;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=SNFcIPC/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 12A584059A;
	Wed,  2 Dec 2026 16:40:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MgP_OwC9iXgP; Wed,  2 Dec 2026 16:40:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8ED7F40669
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796229600;
	b=FOl3xNoKE8BY0DFyDhRYCQNPG5JDD8wxvD5SIt6kpv0ArjzgzBUC9FEt9DeXwFpM6Rk9
	 3U62ZnOq4eEYTxb60kdOvWKS7DECcZ+RWY0bXr00b4rpNDrQKttO2fnvxOzgPT9EGlsKu
	 tuCwR/9z58TplwEiO+qxlepRzEuuAXT/Q9g+x6T/h86Mc6NoPDtYWpzXUgW9M4gD+OaRP
	 NzNC923Wy0sqrusRgZ8aXLVZTdS0R40qqLXRDtE2JY0axWv4eb1SKS+9b+1XU/3F3yv71
	 QgvFZywjGB3tdG8d5n06nBt+fQxDDrUzkFKNiB+ZDEZ1gvPpal94KoRoXAbbymrZ7Ig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796229600;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:DKIM-Signature:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=GmRfX48jZ8huMtPIwV+hShhH0TKHAT6tjzKvUsEjPJk=;
	b=k5irB3GUtjF3F2HUVLJ0F379MD7J1+THGNLwpvcdAVbIkc8d0DdQuTNPaR4qufv3ZVvK
	 UO4FI2lzPy1ItTybd2OPQauN9nU5aBL63wQn8nrnx1cg/28VmeMG3xia5ExVRqlAJ2QhN
	 pKhkNhqjr8LuWfbsVqsuH4Lp0+fROm4XvvejZ/TLNnf8TUS3lNGOWPkjmH5aCL2pN8o8b
	 9Evd0C6YgYYJPYUucqiD/vYf0fv7LU3sRqjfGvJjgv2QjjKErXxN0/puMw5rUKubiohon
	 cvOIOlPg8+oHowHP4RNWYJfGwPtkIqmZr5HFN52Fz41A+XhuzyoGJJ4oa9h6EbQ5Iig==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796229600;
	bh=GmRfX48jZ8huMtPIwV+hShhH0TKHAT6tjzKvUsEjPJk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0gPG0ltZpFQnCaVVtbS1xAUmnzOewv6/FL/rE46797NuqO5diUI/ShPWTvf0GtZEN
	 mBZNe2AFGwyr9bfEPEK1Xdy7cNGaVquzTQHdYlWjGwA2R1cJMYX7BAZM8Yy9ZOKro+
	 NEuh7JYQumWge1dSW+U/hM4yjvbAltiGuyE+Nc4iUwdVzHm1is1uVPuFdhTDgDu5xN
	 qDTtCgL6j/GwhzjeqACexY0SWvWWeNwyS7ye8n2RpLR0xNjZwvraLcni9E7vfCMkMZ
	 lJDpItSZo9fkVUAWt0SuUgX/xigN+rIygOFqGJwBKW/FhuTbEvUeWEunBv2kXC+KOm
	 AhV030VENOK+w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8ED7F40669;
	Wed,  2 Dec 2026 16:40:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EF4982BD
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 16:39:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D0748400F5
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 16:39:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HLkd7osoaS56 for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 16:39:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1A26440012
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=141.14.17.11
X-Greylist: delayed 607 seconds by postgrey-1.37 at util1.osuosl.org;
 Wed, 02 Dec 2026 16:39:56 UTC
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de
 header.a=rsa-sha256 header.s=20260906 header.b=SNFcIPC/
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=141.14.17.11;
 helo=mx3.molgen.mpg.de; envelope-from=pmenzel@molgen.mpg.de;
 receiver=<UNKNOWN> 
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1A26440012
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 16:39:55 +0000 (UTC)
Received: from [141.14.220.44] (g44.guest.molgen.mpg.de [141.14.220.44])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 60C404C2F40105;
 Wed, 02 Dec 2026 17:28:58 +0100 (CET)
Message-ID: <2dbb9aa8-0194-46db-ba48-30beaeda4e4c@molgen.mpg.de>
Date: Wed, 2 Dec 2026 17:28:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] e1000e: add Dell Pro 14 systems to disable K1 list
To: ChunAn Wu <an.wu@canonical.com>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org
References: <20261202021543.119996-1-an.wu@canonical.com>
Content-Language: en-US
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20261202021543.119996-1-an.wu@canonical.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de;
 s=20260906; t=1796228939; 
 h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding;
 bh=GmRfX48jZ8huMtPIwV+hShhH0TKHAT6tjzKvUsEjPJk=; 
 b=SNFcIPC/RDpxyBRZS7l7rcurh+p8F6eF9EK/BvudLeCkkeRFNZapzUM8j2oN/cI3fbIbsyePblo0
 wzQJ+Hb/Pt8klQ5cg5MivSKoVlG9EqdG7RT3BStQRaH/L+IrDVIWmBtKvCHiBE2w8rG4UPAmxbfmGh
 ciNZRRPGu8XrceaSNucNBeUhtbYD9rk/4b1qsKugJknFuoP74HAZ43APqPy5+z0vQmJmbH3uOCaZu6
 fMddtObTlF3sFkoz9ybOqL0oss2QiztsxglHCQOn2Q43icdiPAQuwE3V3tTJqwmUpUuCQhyJzjSTPd
 /VzE0/99qwbE8Dre+KHzj8ftVzjg8NOA==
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

Dear ChunAn,


Thank you for your patch.

Am 02.12.26 um 03:15 schrieb ChunAn Wu:
> On Dell Pro 5 14 P514270 (Nova Lake, I219-LM [8086:57b9]) the link

Please mention the firmware version.

> comes up normally when the cable is connected before boot, but when the
> cable is plugged in after the system has booted, link-up is first
> reported as "1000 Mbps Half Duplex", the link drops immediately and
> comes back as "1000 Mbps Full Duplex", and the port does not get an IP
> address by DHCP.

Above is the problem description. But nothing says, what is done. Please 
mention K1, and why it fixes things – Canonical and Dell have some kind 
of partnership I believe –, if Dell plans on fixing this.

Lastly, please list the devices, and please also mention how much power 
consumption increases.

> Signed-off-by: ChunAn Wu <an.wu@canonical.com>
> ---
>   drivers/net/ethernet/intel/e1000e/netdev.c | 21 +++++++++++++++++++++
>   1 file changed, 21 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
> index 6f85dab5c55c..7d50cbe5f249 100644
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c
> @@ -67,6 +67,27 @@ static const struct dmi_system_id disable_k1_list[] = {
>   			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 16 Plus PB16250"),
>   		},
>   	},
> +	{
> +		.ident = "Dell Pro 5 14 P514270",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 14 P514270"),
> +		},
> +	},
> +	{
> +		.ident = "Dell Pro 7 14 2-in-1 P704270",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 7 14 2-in-1 P704270"),
> +		},
> +	},
> +	{
> +		.ident = "Dell Pro Precision 5 14S PW514270",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro Precision 5 14S PW514270"),
> +		},
> +	},
>   	{
>   		.ident = "Lenovo ThinkPad P14s Gen 5",
>   		.matches = {

The diff looks good.


Kind regards,

Paul
