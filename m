Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6638606A327
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 18:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=mfZMsOv1;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=ey4a2wi5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BCB4B40471;
	Fri, 11 Dec 2026 18:33:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lRRfLhoIeYWW; Fri, 11 Dec 2026 18:33:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8626540433
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797014000;
	b=c3ojE01jpkXKkaoZvUux3qQrSoueet9MtxQVecl0Ff/9mrK7s3WFslJqgEITFU1OVofP
	 XQISwmqFnmck8zMcGSm1xDdP4FxkSvUIyTLtdFE9VWMvcUH5Zzxe179Asct27pOg2JeYP
	 CsYxuVfLL4QMNRBCch4x08YkiKKaakJhs2wbOJkt2pT3YT1yAHyDFqAm+T5QI9zcjrLMU
	 BNEWwRpZyZuPi55Kvs8U31aPoPnlmszpHUnwSSpOBod4uVcyHVbV9EJIKEGstuWAB7b/J
	 vNwDU7aXsni+9my+XVZnm8g6twiObM6ZlFNvATQjbS+aJ2GVGe10hNXUckdHMK50mRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797014000;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 Received:Received:X-Farcaster-Flow-ID:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=P/2oWfjm+Lj7Yr967yIkIIVtTwhIdorkA80DIytz81s=;
	b=Ula4NodGDQu+S3EkcM35vtoNTGqNRbXv+N3+h9PNp4/SG6Sx5bc8uEsfTci+4G3l+53E
	 N8CO2g44fshiqCKRZzDFzDFNcheUPZRSsyGsrL4t5zNGMSEn+Y/YIuEfUag7AqunhTUo9
	 l73cQD36JNrhDK94fuSSvsHvHKCj2rbN1f1f9yF4pSWBJ5PaoJNbJhed1gzz9StURHiWB
	 /oGtGOco3jUOYyiWKxRwmobO/zM5MYQGowy0cPiYQEoEtxFWTgE4K9pc7DmSeGE+1Ym19
	 7jB4zrcxa+J9xah0MHBMaXVDC2SgYz+qdbUzljxFlu91JVJHdPWLkjlmvIQEhyM9cKg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797014000;
	bh=P/2oWfjm+Lj7Yr967yIkIIVtTwhIdorkA80DIytz81s=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mfZMsOv1tDF3dMX0FLEoyCi2e2T6qlF76GA4akQZ875fY4TtO8p2Ks2BZ+bhCArXw
	 jkgoVk9W1CowXmatasUpOa0NyzakaFWjqeNOL7uQColuXviJrsAzxpIq9AvrSAnqqB
	 /5B7acdGuZhXSSae8LAP3+NT5k8B4VtyPaiHDNuQQU+BJKNb+VIYnVNR38l63sCaDz
	 Td/Hp1q+g0D7K791k67l2F9RltHry30y4Xh3bElAH48kY9ycq8QwTSJnhnxgjYXKmr
	 KAWbulfWN4jukqJ2HpMdCJfobR7SeOWA7MDhQf8/776I9iSyFHpqZ8cxpjvka0bt32
	 0ELLPdwxwvFXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8626540433;
	Fri, 11 Dec 2026 18:33:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4E7152FF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 18:33:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3491A6069F
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 18:33:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WLajEYmq6K56 for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 18:33:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B13D560A6F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=52.12.53.23
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=52.12.53.23;
 helo=pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com;
 envelope-from=prvs=7988d7cca=hagan@amazon.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=amazon.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256
 header.s=amazoncorp2 header.b=ey4a2wi5
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com
 (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B13D560A6F
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 18:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
 t=1797013995; x=1828549995;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=P/2oWfjm+Lj7Yr967yIkIIVtTwhIdorkA80DIytz81s=;
 b=ey4a2wi5uAdCZevh6yg7OJWf0VP/6L9QzJJ2IaIsSKG+DASIIS1vC+I/
 ZLI8e729AuPvRVfSFwIy1kQvdfLWRLuJR9NEALDKo0EAhOxEFsAtpG73g
 5xcJ2F7IItlHNyf2sFLWQ31WqXOzhbs9JyhNaue2vklHXVk2VvoFTncOw
 vChIqmbtjRKs0AECczG9xDkO5LZXbfrI99Y6ZgohEaclcYtKoYQrJbyb9
 d5dd/CTyh7HVdXQpK0l7lkX7438ztFWw/HBDkWTq+rLCxkni0DbsPVcbX
 cY/f1P7IQvK63gsOde488wVy72ZOOec0v1lPgeJStLRcacCK9u8HOOsPg g==;
X-CSE-ConnectionGUID: KblEFCeYTF68hdnPTVFF1Q==
X-CSE-MsgGUID: ZwX1Q8h+TCCUbwMsuVhviw==
X-IronPort-AV: E=Sophos;i="6.29,94,1794873600"; 
   d="scan'208";a="36526279"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO
 smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
 by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with
 ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 18:33:14 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:6795]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.41.20:2525]
 with esmtp (Farcaster)
 id a3d88712-4e72-4b1a-a2c6-9246ff97b97e; Fri, 11 Dec 2026 18:33:13 +0000 (UTC)
X-Farcaster-Flow-ID: a3d88712-4e72-4b1a-a2c6-9246ff97b97e
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.217) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 11 Dec 2026 18:33:13 +0000
Received: from dev-dsk-hagan-1f-c6b5e25f.us-east-1.amazon.com (172.19.159.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 11 Dec 2026 18:33:10 +0000
From: "Craig I. Hagan" <hagan@amazon.com>
To: <dima.ruinskiy@intel.com>
CC: <anthony.l.nguyen@intel.com>, <przemyslaw.kitszel@intel.com>,
 <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
 <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
 <pabeni@redhat.com>, <andrew+netdev@lunn.ch>, <linux-kernel@vger.kernel.org>, 
 <tactii@gmail.com>, <aleksandr.loktionov@intel.com>,
 <moriyax.kadosh@intel.com>, <vitaly.lifshits@intel.com>, <hagan@amazon.com>
Subject: Re: [PATCH iwl-net] e1000e: fix link stuck at 10 Mb/s after DMoff exit
Date: Fri, 11 Dec 2026 18:33:02 +0000
Message-ID: <20261211183302.25054-1-hagan@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <1d570574-0cb6-4812-b6d4-aaafec489ad3@intel.com>
References: <20261119221548.10466-1-hagan@amazon.com>
 <1d570574-0cb6-4812-b6d4-aaafec489ad3@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 10:29:13 +0200, Ruinskiy, Dima wrote:
> One thought - if dmoff_at_lsc was set, the watchdog acts on it, but does
> not clear it. It relies on it being rechecked at the next LSC. This is
> OK, as long as that part of the watchdog can be reached only after LSC.
>
> Currently, this looks to be the case, but would it be more prudent to
> clear dmoff_at_lsc inside the watchdog after acting on it? Or is there
> some corner case I am missing here?

Hi Dima,

Thanks for the review. You are right that nothing explicitly clears
dmoff_at_lsc. I believe the resets implicitly clear it, but to be safe,
I am going to post an update to explicitly do this.

	if (mac->dmoff_at_lsc) {
		mac->dmoff_at_lsc = false;
		pcim_state |= E1000_STATUS_PCIM_STATE;
	}

I reran the 7.4.0-rc2 HZ=250 tests with this change behind a Cisco
C9200: 8 switch power cycles and 26 port-shut trials. All ended at
1000 Mb/s Full with jumbo pings passing, and the new path was taken 4
times. I will post v2 as a new thread.

Craig
