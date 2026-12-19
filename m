Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2376C606A32D
	for <intel-wired-lan@archiver.kernel.org>; Sat, 19 Dec 2026 01:43:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=JHbQVJTS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHbpP/uP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EFACA60662;
	Sat, 19 Dec 2026 01:43:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tBTUlsYuhs0H; Sat, 19 Dec 2026 01:43:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 34F2E6067D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797644594;
	b=qU+FZhDyQKPDXzNynV14kcBuhu7Ov9E2fNmsgKZ0kH9gwdRZInv3RBd7/Ju5LjBesWPK
	 FaHDap6qXIIexjoXkj/iPSAxzYHGFETjewirOKwTW6BeoDpH3EC9YZ2AfTmt8dvDJ29yf
	 baiHxEU+mTCL+CfNncJup0ad+xzwVFrZhK8xYW5DOduUGAFuSXGT0Qt5Cuyol8lXSA7f8
	 bya9InP+YNC+kNU8Xt5z7E1GrrLKXsEUgbks2t2AhoulLUaJlnrL5xnwaII+MtK2dnPqA
	 iIPSMEzQxzXt2dWaMxYTFuEjuu/3IsOK/uaQdW0C8v1e7HHzi5wSoRgS2lKfH06UBdg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797644594;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=nILRJQuKOLWggQN8C8Et4WHmmHRroZ/srpFLMxjbTEo=;
	b=oh/WuX8PL3v/sGzPoc3nlft0ku4TwQlO0y0JgYvvyYK4JcMAfKaHtKS3ORfojFH8I1VC
	 2aiIFvXS751IGIC/S33+BkN0WosHVT1oyPK/qurz0mKnNCIpaaDTuUjl3js5leO2Q65eR
	 2E+vEdBaMz6siKjn9U9RGZR9lEQIR99Hb68KTpExPNNnbLhdcfe1UEwp3ybm9LKmxdque
	 ca8+rvYd2SFMbw7XDVdVF/zcsJWW51d6tF/otMgSNWLnETwE7cJdVu3DFoDhHmLWA90dh
	 sL++19UP6J4lRBwNU3coptiBTJIit9VrSLfedU1FmqdLCBvQD+PKbe9Calp4sktdWLg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797644594;
	bh=nILRJQuKOLWggQN8C8Et4WHmmHRroZ/srpFLMxjbTEo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JHbQVJTSixJilnS8HTMuh4icGXMCK59Klab0VNaCxOjccJ7XCZoHHFFTK8R451QeB
	 dQU48k3o2yV+8Ihj3FqfH1ID43wIN16fUzCG4WeKsg5vfRj6hXOwwfRglnyTnJzTev
	 H4mRthbTkqE5LpR5V0Vb09KMLIb6fiCbXTVCZKwABltzu68qndB+6IEvyKF7NOwTsp
	 4RCvx7glApYpDXmNBqMJWqORqWLOJ/jc3hl3far3NyXfHzEuxMp4LW/gs1MvZETuoW
	 mhWFTo2VY/V/aCxLkZ//1fzzs2viky+6Adci8pF6++talTWMNo+HEkIT+TBuOas50k
	 ay+K9lEPMUUDg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 34F2E6067D;
	Sat, 19 Dec 2026 01:43:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 490036C
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 01:43:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3B4958232F
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 01:43:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r_fVihcy-igh for <intel-wired-lan@lists.osuosl.org>;
 Sat, 19 Dec 2026 01:43:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 70E7E822ED
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1336; helo=mail-dy1-x1336.google.com;
 envelope-from=fxgsell@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=GHbpP/uP
Received: from mail-dy1-x1336.google.com (mail-dy1-x1336.google.com
 [IPv6:2607:f8b0:4864:20::1336])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 70E7E822ED
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 01:43:10 +0000 (UTC)
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-38a2dca7d39so4228449eec.0
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 17:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797644590; x=1798249390; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nILRJQuKOLWggQN8C8Et4WHmmHRroZ/srpFLMxjbTEo=;
 b=GHbpP/uPGErSa/SJ8QCVE/o9zxS2M9fWMMIKnyHnIZ/kP09K5QVtZdNdwswOzAXp7V
 xR2OSl0qv9cpJFZTILoLxjkzAlygSi9lOeFB8iZzS5onpP6fepeABA05yHrg52t9Kag9
 hX565n7UAvBuRhenAXE3xeCPRsv8joX5nRoDJoZaN90G6BITmYFPqy1ZqWB6/9In1Sbr
 mlv/1uyJkrCwQHQOb2k2yeTW69CVTTqiq/FO1ghbSWocpmWCseXJRI7MSMGnjquH8TE2
 FjwgFaA0pBoTVzCVAf1R28AacAXHJA/zDMoRgkTsGiw1wXYlbrNOnJmkWvHxdX6uSsyL
 gRcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797644590; x=1798249390;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nILRJQuKOLWggQN8C8Et4WHmmHRroZ/srpFLMxjbTEo=;
 b=iloLcMizrN3AgICR08p+7Pt88/k5YoYYZhgTEwoG+Iv+9ZDmz1Tt4N65fFaSF3hcMR
 mdnY7InqUqeTnBUvFCT6Jm0jiEEkJJxwezWlvznn1A2qtiXCAdkLcTIN/RM2ShJkkovp
 3C4/RKgDkwYXzhf7ncyV8sDrkGsy/tPbnQCHd1B1Z5OEebnCB099mB0m964dNFFDdBHo
 vimAtkB0BRiuYFcLkBe8QxBFITYNTVKDQ/6EnAWY3JPMtk8LBl+/Au9P8FOuLoecxexJ
 VYhtu1k2McHjErPqcoCG/28RzKCCh2GkSQsEq/vNiuFNz7ORrMRlsMqnQIPscArRUXMd
 Wyuw==
X-Forwarded-Encrypted: i=1;
 AL+hErHz1XRYaedzNZCoO4uF7QSR+ST9iAUZg73j3tejKS+BgA8sTU/sFnHntOOKPkkVldx1lx+vSijtvALpUxI3lQY=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEVcNsvYoH3xsl2alRTDaFVCpdll3ZEwXNGrmRvPcxJoAY+jUGu
 jU8pc6kBSSTYfri9lSpJ1LAAj7ObWIIyfWMogR0MaoYKfTKf54jh73ey
X-Gm-Gg: AZFdTZetEc1NHAOWoywJnGCh6r02XD6LwYCESJ6npKagglQ9nUWlkqsGbSa2TD+TMJA
 s/l0FnccLno+jzvaaKZYaoZ+Zi+1doStypKO0MSYUy8bUITxyDWZm/5DTu5bqWhs/okX5g6Gyjh
 KHRGzDcfOXO2OekVyDcx933rE6XDgHI5Nk5M/3YwDt5kofFRgiGzDtMFFiXXpDWZStD52lCutQG
 oF1ltfybTBDMsI3tmdQMc25ePuUWwPpFzwuvgTnqINC6l2ygbpve+GfH+BNAV0VCLFyqlGKQhe0
 kfquLXeXkuNjDxaVmO+SA+wLxWpMlzAWPva319OoiWHB+vcQisFLY4q0Vj1UXXta2JxvTGv3jwf
 jLxawRC4PN6GQwJb6uUGFCpp0Q9F5foPm0R/YCuS23N9ryri0bru8hPvp5rPX35c1lwjIKz5EUC
 BQ4MQGBC86E7N7pk4L4paBaGHGdSePZxhXNRusLtXI6heM8t6FVE6nqXLqy7Lxb9NxwHj1MwzzH
 iEYiDbUU18Tzv+nfAqObQpbz6h3d5hKIpbm5WoEASS2UOXvSPRJkfiR7yYhmEfjt8ly100UpcKQ
 ndugaMoUZ3kr4fx/SHTfdAmVEgB2HdbHM3qS4AUICh4tZbCvYygFalNHEiS8PbtQzVIbIwhr6p1
 COs9iGLRP5Y1poeap2AWN
X-Received: by 2002:a05:7300:8193:b0:386:a8a1:9855 with SMTP id
 5a478bee46e88-38a9ce9fb35mr112115eec.1.1797644589764; 
 Fri, 18 Dec 2026 17:43:09 -0800 (PST)
Received: from magnetar.tailcd130b.ts.net ([103.11.48.23])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a394451sm982022eec.26.2026.12.18.17.43.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 17:43:09 -0800 (PST)
From: =?UTF-8?q?Fran=C3=A7ois-Xavier=20Gsell?= <fxgsell@gmail.com>
To: dima.ruinskiy@intel.com, intel-wired-lan@lists.osuosl.org,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Subject: Re: [PATCH iwl-net 1/2] igc: restore hw_addr on resume after a failed
 register read
Date: Sat, 19 Dec 2026 09:43:05 +0800
Message-ID: <20261219014305.3734297-1-fxgsell@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <a2afa14e-30a3-4e4d-8274-de678cadf830@intel.com>
References: <20261205113710.1833153-2-fxgsell@gmail.com>
 <a2afa14e-30a3-4e4d-8274-de678cadf830@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/12/2026 Dima Ruinskiy wrote:
> Reviewed-by: Dima Ruinskiy <dima.ruinskiy@intel.com>

Hi Dima,

Thanks for the review. v1 has been superseded by v2:
https://lore.kernel.org/r/20261211012057.3209941-1-fxgsell@gmail.com

v2 moves the restore after pci_enable_device_mem() and pci_set_master(),
at the same point igc_io_slot_reset() does it, and uses WRITE_ONCE().
If your Reviewed-by still holds for v2 1/2, could you reply there so
patchwork picks it up?

Thanks,
François-Xavier
