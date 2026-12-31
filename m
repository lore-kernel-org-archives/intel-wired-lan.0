Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD43606A31F
	for <intel-wired-lan@archiver.kernel.org>; Thu, 31 Dec 2026 23:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Sc91si/B;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=earthlink.net header.i=@earthlink.net header.a=rsa-sha256 header.s=dk12062016 header.b=nE7snjFf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E7AB740567;
	Thu, 31 Dec 2026 23:38:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8KzB1zxDwcOd; Thu, 31 Dec 2026 23:38:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2631440355
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798760292;
	b=BEhm6iJXPokjowQ31kfftpaK56UR95YJ/OMSLYGh4OK7DpeJ+z3rlJmbQAQKshHi3zEk
	 VZigKkvsxR0jt4D2EFrehNWMBHl8ZRPAcFWARutVGlxcnttnmRsxn56Fp5ELBQ6uqVJKy
	 5APa14W7Ibah607oQ6bPdz/5aQxn6dba4OCrzaE2b6Qna9CLIPBbodHfNIW/lpOzIQWN1
	 NB8zhzmjSRbq5ca3bewssI6VF7z9XK/KX2fHLZYksFYUSyqi162yXWLuRXpLlNx9Vj0ic
	 CU/AJTYyTGbsnRKaXvnzxdSieFpGOfCDENH5ETdT1puaWs20JpPMwFfZU+gYqHLxu7g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798760292;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=5d3+RlRd//OKyyIUj5hVc/XmBXCt2wXSRghxdJ9jcmo=;
	b=JFtFCP8ipSuFOrA3t9meHGBxQPXRa21NOo0bbeIYO/iucxi3nt64yrGtda9ZcgCM/Irv
	 24WQzTVriLCoUJouMrFLxP1VTii1QmA3OIaKsMQmmDOHYmYTaI2EUwy1xeD0aa4lO1H0h
	 NtDC9IzLM6Qa55wIlGz/kcgxIE0nmEcpBb/8QtEGzjyPiw1ULl9Lcqiw+D7YSxr3+6KPL
	 DG6BNuZnqNiUXRErK7f4MoJdaeI0vplWQjQ3QtalPSGBKkYj8Gfg3yveQrCpm8hGxzsm8
	 G46YHEHx5S/dNu4rrs7ixEasq47hlyPma3lgIalI+wNgXtYV5DcNwGSG475HUtqyOMA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=onemain.com;
	dkim=pass header.d=earthlink.net header.i=@earthlink.net header.a=rsa-sha256 header.s=dk12062016 header.b=nE7snjFf;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798760292;
	bh=5d3+RlRd//OKyyIUj5hVc/XmBXCt2wXSRghxdJ9jcmo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Sc91si/BBrQinOK2/P/oS0REfdS48+Gr9ldYyT7Q4VkImDQRrwjCZGnjV3lnLOrOO
	 3z59IxB759zH4ZLHYr9p2btAh6d+NGH6+OMnaFgcm+fvJSoaXxhoO+yUdqNyWHtHtG
	 r9At6kZ2G6GZC5ijS7sj9pwetCqLjuNmxXoT3DOZ/t+lip9WIw0gkOg+a77qVkZyOj
	 TRbc3OAL2eUMbJ8kCN/lVPfyRXPyRUW+1P6CWNZ0Rppr8nHxEvDvccSWgfMxSlH8+2
	 T5UxnJqWInUho0NIS1taSxfH9ULRpbspfwcRqkbnO0HTIVnu/RJxK0Y5ChQjBR0pix
	 BXxZ7NodTTNnQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2631440355;
	Thu, 31 Dec 2026 23:38:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 57C76DC7
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 23:38:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3DAB340355
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 23:38:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FIrXs4jxQVhH for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 23:38:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3B4BE4033B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=51.81.61.67
X-Greylist: delayed 331 seconds by postgrey-1.37 at util1.osuosl.org;
 Thu, 31 Dec 2026 23:38:10 UTC
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=onemain.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=earthlink.net header.i=@earthlink.net
 header.a=rsa-sha256 header.s=dk12062016 header.b=nE7snjFf
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=51.81.61.67;
 helo=mta-102a.earthlink-vadesecure.net; envelope-from=sln@onemain.com;
 receiver=<UNKNOWN> 
Received: from mta-102a.earthlink-vadesecure.net
 (mta-102b.earthlink-vadesecure.net [51.81.61.67])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3B4BE4033B
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 23:38:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; bh=5d3+RlRd//OKyyIUj5hVc/XmBXCt2wXSRghxdJ
 9jcmo=; c=relaxed/relaxed; d=earthlink.net; h=from:reply-to:subject:
 date:to:cc:resent-date:resent-from:resent-to:resent-cc:in-reply-to:
 references:list-id:list-help:list-unsubscribe:list-unsubscribe-post:
 list-subscribe:list-post:list-owner:list-archive; q=dns/txt;
 s=dk12062016; t=1798759955; x=1799364755; b=nE7snjFfYM0O2YyyszT+OGC+t6k
 VdKxBlyW+S6BFZJ5P3s30ga0ribVp1izhxwUfBa/MY6pXp0G8XeIdWjG9vKce+Cm35FzmLl
 5Rz0osAx61G7tf/88T+0h+OhcMl2OD+7V3fDiq/pQnc1TApKgwjToGCLSxz3CiOAtq64a3/
 NAOqiBgwPC/Gfb5mkNvCp9IHqF02nmjC5LxY10cnjlwklPzTQD0yowFMySCmhgVCEOFiZ48
 8iSj1f//6xpptUAmqh1yNYuOWvnlsTSFkAgHnIsinfKsLiNpe6dIunwcDSLqP+NlQhY8pEZ
 qAdZCfclTqF4R2G2bJ/3pCMOWYTJJOg==
Received: from [192.168.0.23] ([50.53.240.171])
 by vsel1nmtao02p.internal.vadesecure.com with ngmta
 id 8c5af4c8-18f67aa3b10ff224; Thu, 31 Dec 2026 23:32:34 +0000
Message-ID: <656a091b-97e3-4ee6-9da0-f536e099adfd@onemain.com>
Date: Thu, 31 Dec 2026 15:32:23 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] ixgbe: do not handle VF IPsec requests without
 IPsec support
To: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
References: <20261231230849.516139-1-omermetekaya0@gmail.com>
Content-Language: en-US
From: Shannon Nelson <sln@onemain.com>
In-Reply-To: <20261231230849.516139-1-omermetekaya0@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/31/26 15:07, Ömer Mete Kaya wrote:
> adapter->ipsec is NULL if the security engine is disabled in the device
> or if its tables could not be allocated. The VF SA requests do not check
> that, so a trusted VF can crash the PF by sending IXGBE_VF_IPSEC_DEL.
>
> Reject the requests in this case.
>
> Found by Sashiko. Compile tested only.
>
> Fixes: eda0333ac293 ("ixgbe: add VF IPsec management")
> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
> ---
> How to test: send IXGBE_VF_IPSEC_DEL from a trusted VF with adapter->ipsec == NULL
>
>   drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
> index bd397b3d7dea..a1ffb4530f17 100644
> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
> @@ -883,7 +883,7 @@ int ixgbe_ipsec_vf_add_sa(struct ixgbe_adapter *adapter, u32 *msgbuf, u32 vf)
>   	int err;
>   
>   	sam = (struct sa_mbx_msg *)(&msgbuf[1]);
> -	if (!adapter->vfinfo[vf].trusted ||
> +	if (!ipsec || !adapter->vfinfo[vf].trusted ||
>   	    !(adapter->flags2 & IXGBE_FLAG2_VF_IPSEC_ENABLED)) {
>   		e_warn(drv, "VF %d attempted to add an IPsec SA\n", vf);
>   		err = -EACCES;
> @@ -988,7 +988,7 @@ int ixgbe_ipsec_vf_del_sa(struct ixgbe_adapter *adapter, u32 *msgbuf, u32 vf)
>   	u32 pfsa = msgbuf[1];
>   	u16 sa_idx;
>   
> -	if (!adapter->vfinfo[vf].trusted) {
> +	if (!ipsec || !adapter->vfinfo[vf].trusted) {
>   		e_err(drv, "vf %d attempted to delete an SA\n", vf);
>   		return -EPERM;
>   	}

Much of this was written assuming that the only way particular functions 
were called was through a path that had already checked for the validity 
of adaptor->ipsec so as to not have a lot of pointless "check for NULL" 
instructions.  If this is a miss, are there any other misses that should 
be addressed?

You might look at how this is checked in other functions, such as the 
top of ixgbe_ipsec_vf_clear() which gets called by something that 
doesn't know if the ipsec field has been set up, and keep with the 
existing code style.

sln

