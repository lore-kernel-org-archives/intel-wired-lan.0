Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F025606A32C
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 00:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=5eGpN5HC;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=Rcu9fify
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 122FF6F6E7;
	Thu,  3 Dec 2026 00:59:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4KpLJDN_BTqi; Thu,  3 Dec 2026 00:59:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4B1116F82A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796259593;
	b=pKSgQxlmHb/5tKx6GLAOxc+rG0f/gQ3gQKZsGa0k0cgmI6N0sEz63OiZ4i7vcl4Ym8E0
	 T/+XvoI/VEgV3ApJiEDNKGVbYlQ8UgA0vdxIhre/BzfJIY5XmQLY603PUXtaOuETlVp0F
	 8AE6fQV/EjAtpuxy3lxfzpThFrGPO41FGk2gH5KVnTkdUHxBT2zuBvlrmfWG5hrT1ggT6
	 vBHRW1f5h9gkmOCqFMbMukovZHySmBlsOk9aqAJbsxumDs/l59pJutcm/mTn23Sz5E8CD
	 E/anOg5v+jAieFwz0JmRT+8UWXXuIZil+HMc2IgjM2dUfP6zwim3kWBhj0FpOBo4RvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796259593;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=m/e26fRWVThkgunJkoYZ9IiibntQlXcBEAvJAa4pVbU=;
	b=aWOu1qw3b31NCFomtl3h78gxzDyhN3Ed0v7xyJI0U81XwolGjfZxpF+1S1e64FQPZ2yQ
	 YrnHw7zw8pS9L4Z6CJvTuTNFwT7msxi0rFt/aCmfzEXJDPoJktKbRQsCUAA2eYKuPtmr7
	 ijWl6VnZLbmJ7gEtzn7dgnzHNnatFVBCFPLtfVX85YYGBHM6PQiZ55n8i2oJHyqrmmI+d
	 4RuoehjVOPDjHCJREG27+7VSSD9o2Dyg6wo96okobgL8fbGDMaIt4Pu0FUhZoQNOeOwPe
	 RF97Zwax6Y5qPO4o59VPZRgfo4WjoJ8wDaNPxskkPD0opVsTnvMCGjEhc3l2vY+PRgA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796259593;
	bh=m/e26fRWVThkgunJkoYZ9IiibntQlXcBEAvJAa4pVbU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=5eGpN5HCFpOfNOGlSeXYn4V8LR6XphNsQhujxNnRMvfRdN2FDhvGXNYbi7W/FKqdF
	 RRGW3utrROoKlOTPljwWxcTlYZX5W3/1UU6fEAHv6NFySLh1ySiM/DGbHuVUMg1o2T
	 jwX6vczW/jQpzuYMonLglVgAvvp3mP5j2o+6MJuVXeqX4FVIB2qrdDDraohalF5Y6f
	 3KHDnhdAh6gCpuBeBNNTR412+/awzylho/GjU6NZOYKVQ0pIkt8b4k4S38WeUrWwWF
	 VE2mRBadCpe5Y2cWVvurRS3DQEAxPoeOixtYwQDhmqtdiMdkvN7BqdghWbscCyUPKP
	 l7IXlzsoYH+RQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4B1116F82A;
	Thu,  3 Dec 2026 00:59:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C414C109
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 00:59:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AA0F64EFD9
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 00:59:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SDT0L2PTobnU for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 00:59:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4E9954EFB1
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com; envelope-from=an.wu@canonical.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=Rcu9fify
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4E9954EFB1
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 00:59:47 +0000 (UTC)
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id C918F3F7CF
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 00:59:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1796259584;
 bh=m/e26fRWVThkgunJkoYZ9IiibntQlXcBEAvJAa4pVbU=;
 h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
 Content-Type:In-Reply-To;
 b=Rcu9fifyJ5UeLQFZlxqpWiJPEcq6rLzWcK4l6QAkv9qg/51BZIKOeKHDVZH7kDbQE
 Qg0jwHhGEjT6juCyuhEFBS/u+SGzsxegRN0eHr5d4b5IC9i9AMp3nKRh6Jy0Q+sp0Q
 43uuJcy/wREo6IGaBJO6Mz07QG5QYtl4WElwZTNj5IB3jPcHx7lNJWyo13F2W0Hn49
 f3BguIb8lZ4nRSm719XB4rctZ2RGG767v4P7TJ9fFPmXs5V5t1cJoa/mtB9979zfDg
 aONAEuyHpk8p8TuI16cl+mrs+dPMhcZYLT/phlJeC/+SCzin1WrifziM/AxtCRwNWC
 UDj2/GU0+c422fYCLd5xkSpqXGU+062ycp1JN4oFKeYgzlFKozdMzzcrGsF7ew4Tg2
 ktmX4ZVkiicqq4OmEYw58o6UTl9CZ3ozzCPW9JkLq4nZVJ6MH5jY2QbyBIijbew0Iu
 nqE5+QxhJeqTtsf6GQsH8QAf2V49vRLFwY2Sol2UISLj9p1GRaoHB+ACKuU9buvtqT
 0pk1l0ZFnajsoAGvdQFN02w9p6G+YgJn4DSIR3ozKnJtjSRJDVkA1EY3L1X/WkPmHG
 y5sLnpMFs9b8Lkn4SI1xej+gTbAlX5CQtpGF95jr65+BmXHjwoQG9zdJmoE8OzZ2vw
 fDsMZ4jG5Qpm3uJ+LZ3Bg/BM=
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f0422de188so18072125ad.0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 02 Dec 2026 16:59:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796259583; x=1796864383;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=m/e26fRWVThkgunJkoYZ9IiibntQlXcBEAvJAa4pVbU=;
 b=l6eabFuAafStI/kjNViE7g11x6g+GFse+8HfjuJRvmlVHGix/7d2RH92Ap4uZ30wk9
 CCmefSjcCnG7lpg1NfG6KQXcN++WAG3IIwI3Tq/jBYhYVGISd3XZFQ0iZ1Y99n0//SlP
 wTyC/lszdHmK33+8eH5nKx54NNAi8IZCgxlgwRBJhcczvLouhT3TKTGO1Jd5VcFQUpXX
 rYL15a8ysy/RE3WX7ISYlaTkijjMNUEzL9TNolrXBYDP9ikgkXT1b9RmLKD7bXwO1oCX
 OVEwnfP7Op/3z4sBna4BYgNmbNxSXWw2ieX2txrDgfmgJi2WkbBo0Y3hC6gAXen1Xd43
 gb0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErF9/WLBLJR5TpIyKQKT2De6NE5doV31AVSGCPH+ubauetUXnUIYnMJ5mroglTeKlc0aP35mQ/cLtDV8zCAwkTE=@lists.osuosl.org
X-Gm-Message-State: APuU4Z+cGQYebfgAG11vH5nMooTGWvFecuZ4hAsT26P8BfR7uT06RQ6W
 JF+KUFdfkkxGHcg0qJcuud68PuZqDvZL6qmUnDGxhviqgU4oZHtb4b1GLQbfJj8uKdVoXfEeA7L
 knTFUsvW38SuKeHFUFsdioi2wiRvZ95QMIZG1+aa2aRQmQ0kLz+o2c3+vHZarKkVcrDi6kjVJo2
 I1sWkGUi3wpOA=
X-Gm-Gg: AZFdTZcvySegbtu+VwijqsnGhSnYtP2VlFFVkjOs+NS/1I59kkeCUle3MbPV3tHUwlo
 1AyEQVOTN8YaXx/VglV24rVmGy0uynfmaNjLO7lSYB192bouXh6UsV0Pl5E3a9NTBbLRdtd1+xq
 zL/zBlJiSRz20l7/bVAaq+5phKNOgfZi5b0t4Q6NNTriZcM9Ekae4R4pJx3hHQYOk5JcN6zdTeS
 qKhFEetfS2X7jhAVif4hYYQD1eBSoMZOQVuJgEhreRhE0Eeg1JoIIddYb/PsVGINy6V7HBDUPt6
 3YhZ+Hgp0lvNO64e0dM/YjZXxJWalUbfBDTwmlG+rVtuICJbzQNSDbd9gyylc80DfHqnwKBxFQQ
 QdYBSaV4DZzjPEkYUrinz+FrhDxlqwz1Oz3UP8Eidl95f8JriBeaDwxNANMgJTlxhLwkMMaolNA
 ojiE5wg8J2UFUrJMaTMxEkPdpWGNH7dLylGKbZljROvjE3wVxMEHnNTZGbCkyqVQ9P0GPpj/AHa
 oRHd3h2u38rTGoASKvlkBnBMy0GVIKjobjsWuKDwf5Snx/aQL/scXRT8GSBBFqHiovKngHMWA==
X-Received: by 2002:a17:902:db04:b0:2f0:3cbf:743d with SMTP id
 d9443c01a7336-2f19ae679c3mr2186375ad.4.1796259583138; 
 Wed, 02 Dec 2026 16:59:43 -0800 (PST)
X-Received: by 2002:a17:902:db04:b0:2f0:3cbf:743d with SMTP id
 d9443c01a7336-2f19ae679c3mr2186135ad.4.1796259582731; 
 Wed, 02 Dec 2026 16:59:42 -0800 (PST)
Received: from localhost
 (2001-b011-2008-63d2-26db-0706-262b-dd03.dynamic-ip6.hinet.net.
 [2001:b011:2008:63d2:26db:706:262b:dd03])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f17040cc30sm29953605ad.16.2026.12.02.16.59.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:59:42 -0800 (PST)
Date: Thu, 3 Dec 2026 08:59:40 +0800
From: ChunAn Wu <an.wu@canonical.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Subject: Re: [PATCH] e1000e: add Dell Pro 14 systems to disable K1 list
Message-ID: <axC+/KnB/feaQtDo@an-XPS-15-9520>
References: <20261202021543.119996-1-an.wu@canonical.com>
 <2dbb9aa8-0194-46db-ba48-30beaeda4e4c@molgen.mpg.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <2dbb9aa8-0194-46db-ba48-30beaeda4e4c@molgen.mpg.de>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 05:28:55PM +0100, Paul Menzel wrote:
> Dear ChunAn,
> 
> 
> Thank you for your patch.
> 
> Am 02.12.26 um 03:15 schrieb ChunAn Wu:
> > On Dell Pro 5 14 P514270 (Nova Lake, I219-LM [8086:57b9]) the link
> 
> Please mention the firmware version.
> 
> > comes up normally when the cable is connected before boot, but when the
> > cable is plugged in after the system has booted, link-up is first
> > reported as "1000 Mbps Half Duplex", the link drops immediately and
> > comes back as "1000 Mbps Full Duplex", and the port does not get an IP
> > address by DHCP.
> 
> Above is the problem description. But nothing says, what is done. Please
> mention K1, and why it fixes things – Canonical and Dell have some kind of
> partnership I believe –, if Dell plans on fixing this.
> 
> Lastly, please list the devices, and please also mention how much power
> consumption increases.
> 
Hi Paul
    Thank you for your review. I will update the description
and how much power consumption increases once I get the data.

BR
    An
